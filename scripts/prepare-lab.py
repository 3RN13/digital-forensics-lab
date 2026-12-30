"""Offline, fixed-name extraction inside the pinned DFIR container."""
from pathlib import Path
import gzip, hashlib, os, re, shutil, tempfile, zipfile
ROOT=Path('/lab')
FILES={'usb.img':67108864,'usb.E01':67136952,'memory.raw':536870912,'secondary.img':1474560,'ransomcare4.raw':9663676416}
def check(ok,msg):
    if not ok: raise SystemExit(str(msg))
def checksum(path):
    with path.open('rb') as f:
        h=hashlib.sha256()
        for b in iter(lambda:f.read(1048576),b''): h.update(b)
        return h.hexdigest()
def manifest(path):
    result={}
    for line in path.read_text().splitlines():
        h,n=line.split(None,1)
        n=n[2:] if n.startswith('./') else n
        check(re.fullmatch('[0-9a-f]{64}',h) and n not in result,'Invalid manifest '+str(path))
        result[n]=h
    return result
def install(src,path,limit,expected):
    path.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent,delete=False) as f:
        tmp=Path(f.name)
        try:
            total=0
            h=hashlib.sha256()
            for b in iter(lambda:src.read(1048576),b''):
                total+=len(b)
                check(total<=limit,'Unexpected size: '+path.name)
                h.update(b)
                f.write(b)
            check(h.hexdigest()==expected,'Extracted hash mismatch: '+path.name)
            f.close()
            check(not path.exists(),'Destination already exists: '+str(path))
            tmp.replace(path)
        finally:
            if tmp.exists(): tmp.unlink()
    print('Installed',path.name,flush=True)
def main():
    ev=ROOT/'evidence'
    sy=ROOT/'symbols'
    assets=ROOT/'release-assets'
    e=manifest(ev/'SHA256SUMS')
    s=manifest(sy/'SHA256SUMS')
    check(set(e)==set(FILES) and len(s)==2,'Expected v4 evidence and two symbol hashes')
    for n in s:
        check(re.fullmatch(r'windows/ntkrnl(?:pa|mp)\.pdb/[a-fA-F0-9]+-1\.json\.xz',n),'Unexpected symbol entry')
    def dest(n):
        base=ev if n in e else sy
        path=base/n
        check(not path.is_symlink() and base.resolve() in path.resolve().parents,'Unsafe destination')
        return path
    check(dest('secondary.img').is_file(),'Missing secondary.img from repository')
    missing={n for n in list(e)+list(s) if not dest(n).is_file()}
    required=sum(FILES.get(n,2097152) for n in missing)
    check(shutil.disk_usage(ev).free>=required+536870912,'Insufficient local disk space for evidence and working files')
    if not missing:
        print('Files already installed. Preflight will check their hashes.')
        return
    names=['evidence-v4.zip','symbols-v4.zip','ransomcare4.raw.gz']
    for n in names:
        archive=assets/n
        side=assets/(n+'.sha256')
        check(archive.is_file() and side.is_file(),'Missing archive or checksum: '+n)
        check(manifest(side)=={n:checksum(archive)},'Archive checksum failed: '+n)
        print('Verified',n,flush=True)
    for name,items,prefix in [(names[0],['usb.img','usb.E01','memory.raw'],''),(names[1],list(s),'symbols/')]:
        with zipfile.ZipFile(assets/name) as z:
            for n in items:
                if n in missing:
                    with z.open(prefix+n) as src:
                        install(src,dest(n),FILES.get(n,2097152),e.get(n) or s[n])
    if 'ransomcare4.raw' in missing:
        with gzip.open(assets/names[2],'rb') as src:
            install(src,dest('ransomcare4.raw'),FILES['ransomcare4.raw'],e['ransomcare4.raw'])
if __name__=='__main__': main()
