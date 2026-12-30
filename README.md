# Digital Forensics Lab

Recover a deleted archive from a USB image, compare two recovery methods and reconstruct Windows process activity from memory. The lab pairs **Autopsy** in a browser with **The Sleuth Kit, Foremost and Volatility 3** in a Docker terminal.

## Run the lab

**[Start here for the complete setup guide](START_HERE.md)** · [Worksheet](WORKSHEET.md) · [Command reference](DFIR_TOOL_REFERENCE.md) · [Troubleshooting](TROUBLESHOOTING.md)

> [!IMPORTANT]
> A clone contains the scripts and one small disk image. To run the lab, you also need the matching evidence, symbols and Docker images. Reviewing the worksheet and reference requires no installation.

Start Docker in Linux container mode. Open PowerShell on Windows or Terminal on macOS, Linux or WSL. From the folder containing `compose.yaml`, choose **one** route.

| What you have | Windows PowerShell | WSL, Linux or macOS |
|---|---|---|
| Complete reviewer kit copied to local storage | `.\setup.ps1 -Mode Offline` | `bash setup.sh --offline` |
| Six release files and the three Docker images already loaded | `.\setup.ps1 -Mode Local` | `bash setup.sh --local` |
| Access to the [published release](https://github.com/3RN13/digital-forensics-lab/releases) and authenticated GitHub CLI | `.\setup.ps1 -Repo 3RN13/digital-forensics-lab -Tag v1.0.0-rc.1` | `LAB_REPO=3RN13/digital-forensics-lab LAB_TAG=v1.0.0-rc.1 bash setup.sh` |

If you have only the six files and need Docker images, follow [first-time setup](START_HERE.md#six-files). On WSL or Linux where Docker requires sudo, use `DOCKER_SUDO=1 bash setup.sh --local` or the equivalent for your chosen mode.

Once preflight passes, confirm [Autopsy](http://127.0.0.1:8080/vnc.html) opens. In your host terminal, run the following to enter the forensic workstation.

```sh
docker compose run --rm --pull never dfir
```

## What you will examine

| Evidence | Investigation |
|---|---|
| `usb.E01` and `usb.img` | Examine the same disk in two formats. Compare metadata recovery with signature carving. |
| `secondary.img` | Examine a separate file system and identify a deleted entry. |
| `memory.raw` | Compare process enumeration methods on a historical Windows XP capture. |
| `ransomcare4.raw` | Reconstruct process relationships and build a timeline from Windows memory. |

Treat these as independent sources. Save work under `/cases` and leave `/evidence` read-only. Never execute recovered files or contact observed addresses.

Submit the [worksheet](WORKSHEET.md) and requested supporting output through the instructor's designated channel. Keep evidence, answers and case exports out of Git.

See [attribution and handling](ATTRIBUTION.md) for the original projects and training data.
