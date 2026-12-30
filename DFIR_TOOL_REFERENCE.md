# DFIR tool reference

Run these commands in the DFIR container. Replace uppercase placeholders with actual paths or values. Save output under `/cases`, never `/evidence`. Use `-h` or the plugin's help for the installed version.

## Shell and integrity

| Command | Purpose |
|---|---|
| `pwd` | Show current directory |
| `ls -lh /evidence` | List evidence and sizes |
| `mkdir -p /cases/NAME` | Create a working folder |
| `sha256sum FILE` | Calculate a file hash |
| `sha256sum -c SHA256SUMS` | Verify listed files from the manifest directory |
| `ewfverify FILE.E01` | Verify the EWF payload |
| `file FILE` | Identify likely file type |
| `cmp FILE1 FILE2` | Compare bytes; silence and exit status 0 mean identical |
| `COMMAND > OUTPUT` | Save output, overwriting OUTPUT if it exists |
| `COMMAND \| tee OUTPUT` | Display and save output |

## The Sleuth Kit

| Command | Purpose |
|---|---|
| `mmls IMAGE` | Show partition layout, if present |
| `fsstat IMAGE` | Show file-system details |
| `fls -r -p IMAGE` | List entries recursively with paths |
| `fls -r -d -p IMAGE` | List deleted entries |
| `istat IMAGE ADDRESS` | Inspect a metadata record |
| `icat -r IMAGE ADDRESS > /cases/recovered.bin` | Recover data using a metadata address |
| `blkls IMAGE > /cases/unallocated.bin` | Export unallocated file-system blocks |
| `fls -h` | Show options |

For a partitioned image, identify the file-system start sector with `mmls` and use `-o SECTOR` with supported tools. The offset is in sectors. Metadata addresses are not byte offsets. The USB lab image begins with a file system at sector zero.

## Carving and archives

| Command | Purpose |
|---|---|
| `foremost -h` | Show available options |
| `foremost -t zip -i IMAGE -o /cases/NEW_FOLDER` | Carve ZIP signatures to a new output folder |
| `cat /cases/NEW_FOLDER/audit.txt` | Review carve offsets and results |
| `python3 -m zipfile -l ARCHIVE.zip` | List archive members |
| `python3 -m zipfile -t ARCHIVE.zip` | Test archive integrity |

Carving may lose names, paths and timestamps. Fragmentation or overwritten bytes can prevent recovery. Inspect archives without executing their contents. Use a fresh output directory for each Foremost run.

## Autopsy

Create a single-user case under `/cases`. Choose Add Data Source, Disk Image or VM File, and select the assigned image. Set UTC. In File Views, open Deleted Files. Inspect Text and File Metadata, then right-click a file and extract it to your case folder. Ingest results depend on selected modules. Avoid re-adding the same source solely to change display settings.

## Volatility 3

| Command | Purpose |
|---|---|
| `vol -h` | List installed plugins |
| `vol -f RAM windows.info` | Identify kernel and capture context |
| `vol -f RAM windows.pslist` | List linked process structures |
| `vol -f RAM windows.psscan` | Scan for process structures |
| `vol -f RAM windows.pstree` | Show parent and child relationships |
| `vol -f RAM windows.cmdline` | Inspect available command lines |
| `vol -f RAM windows.malware.malfind` | Find potentially suspicious memory regions |
| `vol -f RAM windows.netscan` | Scan supported Windows network structures |
| `vol -f RAM windows.dlllist` | List available loaded DLLs |
| `vol -f RAM windows.handles` | Inspect process handles |
| `vol -f RAM windows.registry.hivelist` | List discoverable registry hives |
| `vol -f RAM windows.filescan` | Scan for file objects |
| `vol -f RAM windows.pslist -h` | Show plugin-specific options |

Use the installed help to check plugin availability and filters. The workshop wrapper runs offline using the supplied symbols. XP does not support the Windows 10 netscan workflow here. Empty output, unavailable command lines and scan-only records require careful interpretation. A flagged region alone does not prove malware. Do not dump or execute code.

## Network reference

Wireshark is a lecture reference for this workshop. Open an authorized capture, use Statistics > Conversations, then inspect packets. Example display filters include `dns`, `ip.addr == 192.0.2.10` and `tcp.stream eq 7`. Encryption may hide payload content. A connection alone does not establish data theft.
