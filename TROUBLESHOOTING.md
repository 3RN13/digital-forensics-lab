# Lab troubleshooting

[Back to the lab](README.md)

## Verify a download

Compare the complete output hash with the trusted checksum supplied for that exact ZIP. Run one command from the download folder. On mismatch, stop and obtain a verified copy.

| System | Command |
|---|---|
| Windows PowerShell | `Get-FileHash ./Digital-Forensics-Lab-RC3.zip -Algorithm SHA256` |
| macOS | `shasum -a 256 -c Digital-Forensics-Lab-RC3.zip.sha256` |
| Linux or WSL | `sha256sum -c Digital-Forensics-Lab-RC3.zip.sha256` |

## Offline kit

Use the instructor's USB folder with its own compose.yaml. Copy that entire folder to a writable local drive. The standard ZIP references online images. Adding a TAR alone to the standard ZIP does not convert it to the USB edition.

From the copied folder compare the SHA-256 of `offline/images-amd64.tar` with the trusted `offline/IMAGES.sha256`. Use `Get-FileHash ./offline/images-amd64.tar` on Windows, `shasum -a 256 -c offline/IMAGES.sha256` on macOS, or `sha256sum -c offline/IMAGES.sha256` on Linux.

Load once with `docker load -i offline/images-amd64.tar`. Then follow the normal startup steps. Docker must already be installed. Leave the archive and evidence names intact.

## If startup fails

Run these commands in the host terminal beside compose.yaml. If you see a forensic shell prompt, type `exit` first.

```sh
docker compose ps -a
docker compose logs --tail 40 prepare check
```

| Symptom | Next action |
|---|---|
| Cannot find compose.yaml or release assets | Extract the complete release into a fresh folder. Open the inner folder containing compose.yaml. |
| Docker unavailable | Start Docker. Confirm `docker info` reports Linux containers and `docker compose version` works. For WSL, enable integration for that distribution or use Windows PowerShell. No PS1 file is required. |
| Image download blocked or emulation unavailable | Confirm network access to Docker Hub and GHCR. Use the complete offline kit for a download issue. Apple Silicon needs working amd64 emulation. Pair up if unsupported. |
| Check seems idle | Hashing a 9 GB capture can take minutes. Check the logs before restarting. Exit 0 means success. |
| Check failed or symbol error | Save the error and stop. Confirm free space. Ask for a clean package. Never edit the manifests or skip verification. |
| Port conflict | Stop the other lab if it is yours, or add a line `LAB_PORT=18081` to a plain file named `.env` next to compose.yaml. Run startup again and use port 18081. |
| Browser blank | Check `docker compose logs --tail 40 novnc autopsy`, wait for the GUI, and use the printed local port from `docker compose ps`. |
| No dfir container listed | Expected. Open it with `docker compose run --rm --no-deps dfir` after both checks pass. |
| Case or output disappeared | Check the same extracted folder and /cases. Avoid simultaneous copies of the same edition. Close cases before shutdown. |
| Foremost rejects destination | Choose a new folder name for each run. Keep the previous output. |
| Archive utility missing | Use Python 3 zipfile inside the forensic shell. See the reference. |
