# Start here

Complete setup before class. Use PowerShell on Windows or Terminal on Mac/Linux. Run commands from the workshop folder unless told otherwise.

## 1. Check Docker

Start Docker Desktop and use Linux containers. Windows needs the WSL 2 backend. A separate Linux distribution is unnecessary for these PowerShell steps.

```
git --version
docker version
docker compose version
```

If Docker cannot show a Server section, stop and see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## 2. Get the workshop

**GitHub route**

1. Open the private repository link from your instructor. Copy its HTTPS clone URL.
2. Replace the two placeholders below with the URL and folder name.

```
git clone REPOSITORY_URL
cd REPOSITORY_FOLDER
```

3. Check out the release tag supplied by your instructor with `git checkout TAG`, replacing TAG.
4. Download the matching `evidence-v4.zip` and `symbols-v4.zip` from the release. Extract the contents of the evidence archive into `evidence/`. Extract the symbols archive at the repository root so files merge into `symbols/`.
5. Place the separately supplied `ransomcare4.raw` in `evidence/`. Use the instructor's approved source or USB.

**USB route**

1. Copy the entire workshop folder from the approved USB to your local drive.
2. Open PowerShell or Terminal in that folder. Keep the folder structure intact.

## 3. Prepare images

For the GitHub route, run the helper for your system.

Windows PowerShell

```powershell
.\scripts\setup-images.ps1
```

Mac/Linux

```bash
bash scripts/setup-images.sh
```

For the USB route, verify the archive hash against `offline/IMAGES.sha256` before loading.

Windows

```powershell
Get-FileHash offline/images-amd64.tar -Algorithm SHA256
docker load -i offline/images-amd64.tar
.\scripts\setup-images.ps1 -VerifyOnly
```

Mac/Linux

```bash
shasum -a 256 offline/images-amd64.tar
docker load -i offline/images-amd64.tar
bash scripts/setup-images.sh --verify-only
```

Stop if a hash differs or a helper reports failure.

## 4. Check readiness

```
docker compose run --rm --pull never dfir /scripts/preflight.sh
```

Look for evidence and symbol checks marked OK, E01 verification SUCCESS and the final PASS. Report any failure to your instructor. A Cridex scan warning can be handled with the worksheet alternate.

## 5. Open the tools

```
docker compose up -d --pull never --no-build novnc autopsy
docker compose ps
```

Open [Autopsy](http://localhost:8080/vnc.html) in your browser. Wait for the Autopsy window.

Open the forensic terminal in a second host terminal

```
docker compose run --rm --pull never dfir
```

Inside the container, check

```bash
ls -lh /evidence
vol -h
```

Type `exit` to leave the container. Tell your instructor when preflight passes, Autopsy opens and the terminal shows Volatility help.

## When finished

Close the Autopsy case, exit the forensic terminal and run `docker compose down` on the host. Your case files remain in `cases/`.
