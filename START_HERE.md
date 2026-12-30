# Start here

**First-time reviewer?** If the GitHub release is unavailable, use the complete reviewer kit or obtain the six release files from the instructor. A repository clone alone cannot run the exercise.

## 1. Check your workstation

- Use a local folder with about 30 GB free as a starting estimate. Allow room for Docker storage. Copy USB files locally before running anything.
- Start Docker with Linux containers and Compose v2. On Windows, use PowerShell with Docker Desktop or a Docker-integrated WSL distribution. Stay in the same shell throughout setup.
- Apple Silicon needs linux/amd64 emulation. Confirm the lab works before class. Python runs in the container.

Run these commands on the host. If the first command fails or does not print `linux`, check Docker before continuing.

```sh
docker info --format '{{.OSType}}'
docker compose version
```

If Docker requires elevated access on WSL/Linux, use `sudo docker` for direct Docker commands and prefix Bash setup commands with `DOCKER_SUDO=1`. Keep Git and GitHub CLI under your own account.

## 2. Open the lab folder

**Complete kit** — Copy the provided folder to local storage and open a terminal in the folder containing `compose.yaml`, `setup.ps1` and `setup.sh`. Skip cloning.

**Repository access** — Use the following if your GitHub account has access and SSH is configured. If you already cloned the repository, open its folder instead.

```sh
git clone git@github.com:3RN13/digital-forensics-lab.git
cd digital-forensics-lab
```

For HTTPS, use `git clone https://github.com/3RN13/digital-forensics-lab.git` instead of the SSH clone command. Use an authenticated Git credential manager or GitHub CLI.

## 3. Choose one setup method

### A. Complete reviewer kit or USB

Confirm the folder includes `offline/images-amd64.tar`, `offline/IMAGES.sha256` and the six files listed in method B. Offline setup checks and imports the Docker archive. It needs no GitHub login.

**Windows PowerShell**

```powershell
.\setup.ps1 -Mode Offline
```

**WSL, Linux or macOS**

```bash
bash setup.sh --offline
```

<a id="six-files"></a>
### B. Six files from the instructor

Create a folder named `release-assets` beside `compose.yaml`. Copy these six files directly into it. Leave them compressed.

```text
evidence-v4.zip
evidence-v4.zip.sha256
symbols-v4.zip
symbols-v4.zip.sha256
ransomcare4.raw.gz
ransomcare4.raw.gz.sha256
```

**First installation with internet** — Run both lines for your platform. The first downloads the three pinned images from the registries. Skip that line only if those images are already installed. Stop if the first command fails.

**Windows PowerShell**

```powershell
.\scripts\setup-images.ps1
.\setup.ps1 -Mode Local
```

**WSL, Linux or macOS**

```bash
bash scripts/setup-images.sh
bash setup.sh --local
```

If Docker requires sudo, prefix **both** Bash lines with `DOCKER_SUDO=1`. If the registries are unavailable and you lack the images, use method A.

### C. Download from a published GitHub release

Use this method only after the instructor confirms the [release](https://github.com/3RN13/digital-forensics-lab/releases) includes all six files. The example uses `v1.0.0-rc.1`. Substitute the assigned tag if different. Online mode replaces same-named files in `release-assets/`.

Install GitHub CLI in the shell you are using. Run `gh auth login` if needed. SSH access for Git alone does not sign in the CLI. Confirm access before setup.

```sh
gh release view v1.0.0-rc.1 --repo 3RN13/digital-forensics-lab
```

**Windows PowerShell**

```powershell
.\setup.ps1 -Repo 3RN13/digital-forensics-lab -Tag v1.0.0-rc.1
```

**WSL, Linux or macOS**

```bash
LAB_REPO=3RN13/digital-forensics-lab LAB_TAG=v1.0.0-rc.1 bash setup.sh
```

## 4. Verify the lab

1. Look for the five evidence checks, `ewfverify: SUCCESS`, the final CLI preflight PASS and both GUI containers starting. A failed integrity check means stop and contact the instructor.
2. Open [Autopsy](http://127.0.0.1:8080/vnc.html). Wait for the Autopsy window inside the browser.
3. In your host terminal, from the lab folder, enter the forensic workstation.

```sh
docker compose run --rm --pull never dfir
```

Run the next commands **inside the container**.

```bash
ls -lh /evidence
vol -f /evidence/ransomcare4.raw windows.info
```

Check for Windows system information and a local path under `/symbols/`. Type `exit` to return to the host.

**Reviewer check** — Create a single-user Autopsy case under `/cases`. Add `/evidence/usb.E01` as a disk image, choose UTC and browse File Views → Deleted Files. Add `/evidence/secondary.img` as another source. Close and reopen the case to confirm persistence. Use the [worksheet](WORKSHEET.md) to review the exercise.

## 5. Stop and return later

Close the Autopsy case and exit the forensic shell. From the host lab folder, run `docker compose down`. Files remain under `cases/`.

To return, start Docker and run the following from the same folder. Reopen the browser URL from step 4. You do not need to repeat setup.

```sh
docker compose up -d --pull never --no-build novnc autopsy
docker compose run --rm --pull never dfir
```

## If port 8080 is busy

If preflight passed and only GUI startup failed, run this from the host lab folder. It leaves the other application alone.

**Windows PowerShell**

```powershell
$env:LAB_PORT = '8081'
docker compose up -d --pull never --no-build novnc autopsy
```

**WSL, Linux or macOS**

```bash
LAB_PORT=8081 docker compose up -d --pull never --no-build novnc autopsy
```

For WSL with sudo use `sudo env LAB_PORT=8081 docker compose up -d --pull never --no-build novnc autopsy`. Open [Autopsy on 8081](http://127.0.0.1:8081/vnc.html). Repeat the port override on future launches.

See [troubleshooting](TROUBLESHOOTING.md) for other errors. Report your platform, setup method and the first failed command. Omit credentials and evidence contents.
