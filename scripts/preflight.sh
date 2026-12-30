#!/bin/bash
set -euo pipefail
for t in sha256sum ewfverify fsstat fls icat foremost python3 file cmp vol; do
    command -v "$t" >/dev/null || { echo "Missing: $t"; exit 1; }
done
[[ "${WC_SYMBOL_PREP:-0}" != 1 ]] || { echo "Preflight must be offline"; exit 1; }
cd /evidence
for f in usb.img usb.E01 memory.raw secondary.img ransomcare4.raw; do
    grep -Eq "^[0-9a-f]{64}  ${f//./\\.}$" SHA256SUMS || { echo "Missing manifest entry: $f"; exit 1; }
done
sha256sum -c SHA256SUMS
ewfverify usb.E01
fsstat usb.img >/dev/null
fsstat secondary.img >/dev/null
cd /symbols
[[ -s SHA256SUMS ]] || { echo "Missing symbol manifest; contact instructor"; exit 1; }
sha256sum -c SHA256SUMS
cd /cases
probe=$(mktemp /cases/.preflight.XXXXXX)
rm -f "$probe"
logs=$(mktemp -d /tmp/wc-preflight.XXXXXX)
save_errors() {
    status=$?
    if [[ $status -ne 0 ]]; then
        mkdir -p /cases/preflight-errors
        cp "$logs"/*.txt /cases/preflight-errors/ 2>/dev/null || true
        echo "Preflight failed; see /cases/preflight-errors and contact instructor." >&2
    fi
    rm -rf "$logs"
    return "$status"
}
trap save_errors EXIT
# Require actual parsed process output, not just recognition of a command.
vol -h > "$logs/vol-help.txt" 2>&1
vol -f /evidence/ransomcare4.raw windows.info > "$logs/ransomcare-info.txt" 2>&1
grep -q 'Symbol' "$logs/ransomcare-info.txt" || { echo "Check Windows info output"; exit 1; }
vol -f /evidence/ransomcare4.raw windows.pslist > "$logs/ransomcare-pslist.txt" 2>&1
grep -Eq '(^|[[:space:]])(System|explorer\.exe)([[:space:]]|$)' "$logs/ransomcare-pslist.txt" || { echo "No expected process in RansomCare output"; exit 1; }
if vol -f /evidence/memory.raw windows.info > "$logs/cridex-info.txt" 2>&1 &&
   vol -f /evidence/memory.raw windows.psscan > "$logs/cridex-psscan.txt" 2>&1 &&
   grep -Eq '(^|[[:space:]])(System|explorer\.exe)([[:space:]]|$)' "$logs/cridex-psscan.txt"; then
    echo "PASS: optional Cridex process-scan warm-up available."
else
    echo "OPTIONAL Cridex: unsupported or symbols unavailable. Use RansomCare alternative for Q10."
fi
echo "PASS: CLI tools, Volatility 3 RansomCare info/pslist offline, five evidence checks, symbols, E01 integrity, file systems and writable case folder."
echo "Verify Autopsy GUI separately."
