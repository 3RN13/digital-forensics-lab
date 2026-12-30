# Digital Forensics Lab

Investigate deleted files and Windows memory with Autopsy, The Sleuth Kit, Foremost and Volatility 3.

## Start the lab

1. Start Docker Desktop in Linux container mode, or use Docker Engine with Compose v2. Plan for 30 GB of free space. The first launch needs internet access for Docker images unless they are already available locally.
2. Extract the **class ZIP** into a local folder. Open a terminal in the folder with `compose.yaml`. If you cloned this repository, copy the supplied `release-assets` folder next to `compose.yaml` first. Leave the files inside it compressed.
3. Run **one command** for your computer.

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
