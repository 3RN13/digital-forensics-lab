# Digital forensics lab setup

Use an approved local folder with Docker running in Linux container mode and Compose v2. Reserve at least 30 GB of free space as a planning estimate. The images use linux/amd64. Apple Silicon requires working emulation. Windows students can use PowerShell with Docker Desktop and the WSL 2 backend. If using a WSL terminal instead, enable integration for that distribution.

## Choose one setup route

Run from the cloned workshop folder containing compose.yaml. Keep your cases closed during setup.

| Route | Windows PowerShell | WSL, Linux or macOS |
|---|---|---|
| Online, after the release is published | `./setup.ps1` | `bash setup.sh` |
| Offline, after copying the complete USB kit locally | `./setup.ps1 -Mode Offline` | `bash setup.sh --offline` |
| Local pilot with images already loaded and archives copied | `./setup.ps1 -Mode Local` | `bash setup.sh --local` |

For online setup install GitHub CLI and sign in with `gh auth login` using an account with private repository access. Clone the instructor-specified release. The defaults are warriorcompanions/digital-forensics and v1.0.0-rc.1. For another release, use `./setup.ps1 -Repo OWNER/REPO -Tag TAG` or `LAB_REPO=OWNER/REPO LAB_TAG=TAG bash setup.sh`. Online setup replaces matching downloads in release-assets. If scripts are blocked, contact the instructor. Do not bypass local policy.

For the offline route include offline/images-amd64.tar and offline/IMAGES.sha256. For both local and offline routes include the three archives and their .sha256 files under release-assets unless the lab evidence and symbols are already extracted. Use a trusted copy. Setup runs Python inside the lab container. No host Python is required. On WSL or Linux with approved sudo access for Docker, prefix the Bash setup command with `DOCKER_SUDO=1`.

## Check readiness

Wait for the final preflight PASS. Open the address printed by setup and check that the Autopsy window appears. In a host terminal in the workshop folder, run:

```
docker compose run --rm --pull never dfir
```

Check `vol -h` inside the DFIR terminal. Use the worksheet when instructed. Save work under /cases. If preflight fails, send the error to your instructor. Existing evidence is never intentionally replaced. A checksum failure requires reviewing the affected file before retrying. See [troubleshooting](TROUBLESHOOTING.md).

## Reopen an installed lab

Start Docker and run these from the workshop folder. You can skip setup and downloads.

```
docker compose up -d --pull never --no-build novnc autopsy
docker compose run --rm --pull never dfir
```

Open http://127.0.0.1:8080/vnc.html or use your assigned port. On WSL/Linux prefix Docker commands with sudo if required. Close the case, type `exit` and run `docker compose down` on the host when done.
