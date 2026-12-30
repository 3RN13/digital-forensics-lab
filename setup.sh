#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mode=${1:---auto}
case "$mode" in --auto|--online|--offline|--local) ;; *) echo 'Choose --online, --offline or --local'; exit 2;; esac
D=(docker)
if [[ ${DOCKER_SUDO:-0} == 1 ]]; then D=(sudo env LAB_PORT="${LAB_PORT:-8080}" docker); fi
[[ $("${D[@]}" info --format '{{.OSType}}') == linux ]] || { echo 'Start Docker in Linux container mode.'; exit 1; }
"${D[@]}" compose config -q
mkdir -p release-assets cases cache
if [[ "$mode" == --auto ]]; then
  if [[ ! -s evidence/ransomcare4.raw ]]; then
    for file in evidence-v4.zip symbols-v4.zip ransomcare4.raw.gz; do
      [[ -s "release-assets/$file" && -s "release-assets/$file.sha256" ]] || {
        echo "Fetching lab files from GitHub Releases."
        mode=--online; break; }
    done
  fi
fi
if [[ "$mode" == --auto ]]; then
  if bash scripts/setup-images.sh --verify-only >/dev/null 2>&1; then
    mode=--local
  elif [[ -f offline/images-amd64.tar ]]; then
    mode=--offline
  else
    echo "Downloading the three pinned Docker images."
    bash scripts/setup-images.sh
    mode=--local
  fi
fi
if [[ "$mode" == --online ]]; then
  command -v gh >/dev/null || { echo 'Install GitHub CLI or use --local with the six release files.'; exit 1; }
  gh auth status --hostname github.com
  gh release download "${LAB_TAG:-v1.0.0-rc.1}" --repo "${LAB_REPO:-3RN13/digital-forensics-lab}" --dir release-assets --clobber \
    -p evidence-v4.zip -p evidence-v4.zip.sha256 -p symbols-v4.zip -p symbols-v4.zip.sha256 -p ransomcare4.raw.gz -p ransomcare4.raw.gz.sha256
fi
if [[ "$mode" == --offline ]]; then
  if command -v sha256sum >/dev/null; then
    actual=$(sha256sum offline/images-amd64.tar)
  else
    actual=$(shasum -a 256 offline/images-amd64.tar)
  fi
  [[ "${actual%% *}" == "$(awk 'NR==1{print $1}' offline/IMAGES.sha256)" ]] || { echo 'Offline archive checksum failed'; exit 1; }
  "${D[@]}" load -i offline/images-amd64.tar
fi
if [[ "$mode" == --online ]]; then bash scripts/setup-images.sh; else bash scripts/setup-images.sh --verify-only; fi
"${D[@]}" run --rm --pull never --platform linux/amd64 --network none --user "$(id -u):$(id -g)" \
  -v "$PWD/scripts:/scripts:ro" -v "$PWD/release-assets:/lab/release-assets:ro" -v "$PWD/evidence:/lab/evidence" -v "$PWD/symbols:/lab/symbols" \
  --entrypoint python3 wc-forensics/dfir:v4-amd64 /scripts/prepare-lab.py
"${D[@]}" compose run --rm -T --pull never dfir /scripts/preflight.sh
"${D[@]}" compose up -d --pull never --no-build novnc autopsy
echo "Open http://127.0.0.1:${LAB_PORT:-8080}/vnc.html and confirm Autopsy appears."
echo "DFIR shell: ${D[*]} compose run --rm --pull never dfir"
