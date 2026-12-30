# Digital Forensics Lab

Investigate deleted files and Windows memory with Autopsy, The Sleuth Kit, Foremost and Volatility 3.

## Start the lab

You need access to this private repository, Git, GitHub CLI (gh), Docker with Compose v2 and about 30 GB free. Start Docker in Linux container mode. On Windows, use PowerShell or a Docker-integrated WSL distribution. Use the same terminal for sign-in and setup.

### First launch

Connect to the internet. Sign in with the account that has repository access. Skip sign-in if already authenticated. If you already cloned the repository, open it and go straight to the setup command.

```sh
gh auth login --hostname github.com
gh repo clone 3RN13/digital-forensics-lab
cd digital-forensics-lab
```

Setup downloads the evidence and symbols from the private GitHub release and gets the Docker images. Keep the terminal open while the files are verified and unpacked.

| Terminal | Command |
|---|---|
| Windows PowerShell | `.\setup.ps1` |
| WSL, Linux or macOS | `bash setup.sh` |

Wait for the checks to pass. Open **[Autopsy](http://127.0.0.1:8080/vnc.html)** and confirm the application window appears. If setup prints another address, use that one.

## Try the tools

**Disk analysis** — In Autopsy, create a single-user case under `/cases`. Add `/evidence/usb.E01` as a disk image, select UTC and open **File Views → Deleted Files**. Select a file to inspect its text and metadata.

**Memory analysis** — From the same folder, run the terminal command printed by setup. For most systems this is:

```sh
docker compose run --rm --pull never dfir
```

Inside the forensic terminal, run:

```sh
vol -f /evidence/ransomcare4.raw windows.info
```

Look for the Windows build and symbol path. Type `exit` to return to the host.

## Finish and return

Close the Autopsy case, exit the forensic terminal and run `docker compose down`. Your work stays in `cases/`. To return, run the same setup command. It reuses installed evidence and images.

Keep evidence read-only. Save exports under `/cases`. Never run recovered files or contact addresses found in the evidence.

[Tool reference](DFIR_TOOL_REFERENCE.md) · [Troubleshooting](TROUBLESHOOTING.md) · [Sources and credits](ATTRIBUTION.md)
