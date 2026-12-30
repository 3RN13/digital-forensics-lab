#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
mode=${1:---online}
[[ "$mode" == --online || "$mode" == --verify-only ]] || { echo "Usage: bash scripts/setup-images.sh [--online|--verify-only]"; exit 2; }
tags=(wc-forensics/dfir:v4-amd64 wc-forensics/novnc:v4-amd64 wc-forensics/autopsy:v4-amd64)
seen=()
D=(docker)
[[ "${DOCKER_SUDO:-0}" != 1 ]] || D=(sudo docker)
while IFS='|' read -r tag ref id extra || [[ -n "${tag:-}" ]]; do
    [[ -n "$tag" && "$tag" != \#* ]] || continue
    id=${id%$'\r'}
    [[ " ${tags[*]} " == *" $tag "* && " ${seen[*]:-} " != *" $tag "* && -z "$extra" && "$ref" =~ ^[^[:space:]]+@sha256:[0-9a-f]{64}$ && "$id" =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "Invalid images.lock record for $tag"; exit 1; }
    seen+=("$tag")
    if [[ "$mode" == --online ]]; then
        "${D[@]}" pull --platform linux/amd64 "$ref"
        actual=$("${D[@]}" image inspect --format '{{.Id}}|{{.Os}}/{{.Architecture}}' "$ref")
        [[ "$actual" == "$id|linux/amd64" ]] || { echo "Image mismatch: $ref ($actual)"; exit 1; }
        "${D[@]}" tag "$ref" "$tag"
    fi
    actual=$("${D[@]}" image inspect --format '{{.Id}}|{{.Os}}/{{.Architecture}}' "$tag")
    [[ "$actual" == "$id|linux/amd64" ]] || { echo "Wrong local image: $tag ($actual)"; exit 1; }
    echo "PASS: $tag"
done < images.lock
[[ ${#seen[@]} -eq 3 ]] || { echo "images.lock incomplete. Instructor must freeze three images."; exit 1; }
echo "PASS: all three locked linux/amd64 images"
