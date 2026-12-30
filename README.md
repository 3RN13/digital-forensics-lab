# WarriorCompanions | Digital Forensics Workshop

Investigate disk and memory evidence with Autopsy, The Sleuth Kit, Foremost and Volatility 3. Practice preserving evidence, recovering deleted files, carving an archive and building a defensible timeline.

## Start here

1. Open [START_HERE.md](START_HERE.md) and complete the readiness checks before class.
2. During the exercise, record findings in [WORKSHEET.md](WORKSHEET.md).
3. Use [DFIR_TOOL_REFERENCE.md](DFIR_TOOL_REFERENCE.md) for syntax and [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for setup errors.

## Investigation materials

| Source | Purpose |
|---|---|
| usb.img / usb.E01 | Two formats of the same FAT32 disk |
| secondary.img | Separate small disk for a file-system comparison |
| memory.raw | Historical Windows XP memory sample |
| ransomcare4.raw | Windows memory investigation |

The two memory captures and the two disks are independent sources. Work on copies or read-only mounts. Never execute recovered files or contact observed addresses.

## How it runs

Docker Compose provides an Autopsy browser session and a forensic terminal. Windows uses Docker Desktop's Linux engine. Mac and Linux use the same containers. The images target amd64; Apple Silicon needs working emulation and a successful preflight. Use an instructor-validated workstation if your device cannot run them.

The Git repository contains instructions, scripts and a small supplemental disk. Obtain the matching evidence, symbols and Docker images using the release instructions. Large evidence is distributed separately. The approved USB contains the same release for offline setup. Docker images are locked to the tested release; do not substitute latest tags.

## Working safely

Evidence is mounted read-only. Save case files and exports under `cases/`. Keep collected evidence, case files and answers within the approved training environment. Do not commit them to GitHub. A hash match confirms consistency with the reference, not the origin or completeness of a capture.

## Submission

Submit your completed worksheet and the supporting output or screenshots requested by your instructor. Keep disk images, memory captures and recovered archives out of the submission.

## Credits

See [ATTRIBUTION.md](ATTRIBUTION.md) for upstream projects and evidence credits. Review upstream licenses and distribution terms before sharing this workshop.
