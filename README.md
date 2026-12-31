<div align="center">

# 🔍 Digital Forensics Lab

### EVIDENCE HUNT &nbsp; / &nbsp; Disk recovery & Windows memory

![Level — Intermediate](https://img.shields.io/badge/LEVEL-INTERMEDIATE-136f63?style=for-the-badge)
![20 core flags](https://img.shields.io/badge/CORE-20%20FLAGS-115b99?style=for-the-badge)
![100 points plus 10 bonus](https://img.shields.io/badge/SCORE-100%20%2B%2010-d78a14?style=for-the-badge)

**A deleted ZIP. A hidden message. A text editor with an unexpected parent.**

[**📦 Get the RC3 lab**](https://github.com/3RN13/digital-forensics-lab/releases/tag/v2.0.0-rc.3) &nbsp; · &nbsp; [**Quick start**](#quick-start) &nbsp; · &nbsp; [**How to play**](#how-to-play) &nbsp; · &nbsp; [**Troubleshooting**](TROUBLESHOOTING.md)

</div>

You and a partner will examine two disks and a Windows memory capture. Recover a deleted archive two ways, find a code inside a picture, then trace a short-lived process through memory. At the end, be ready to **show another analyst exactly where you found one flag**.

> [!IMPORTANT]
> **Before class, download `Digital-Forensics-Lab-RC3.zip` and its matching `.sha256` file from the [release assets](https://github.com/3RN13/digital-forensics-lab/releases/tag/v2.0.0-rc.3).** The lab ZIP is about 507 MB. GitHub’s **Code → Download ZIP**, the automatic source archives and a Git clone all leave out the evidence. You can do the entire lab without installing Git or GitHub CLI.

## Quick start

**Set up 24–48 hours early.** The first launch downloads several GB of Docker images. If you received a USB kit, follow the [offline instructions](TROUBLESHOOTING.md#offline-kit) before step 2.

### 1 · Prepare your laptop

- [ ] Sign in to GitHub with an account that can read this repository, or use the instructor-supplied package.
- [ ] Start Docker Desktop in **Linux container mode**, or use Docker Engine with Compose v2 or later. Allow **30 GB free** on a local drive.
- [ ] [Verify the ZIP’s SHA-256](TROUBLESHOOTING.md#verify-a-download). If it differs from the trusted checksum, stop and request a fresh copy.
- [ ] Extract the entire ZIP to a local folder outside cloud sync. Leave the archives inside `release-assets` compressed.

**Windows** users can work directly in PowerShell. **macOS and Linux** users can use Terminal. On Apple Silicon, confirm that Docker can run `linux/amd64` images before class. No separate forensic tool installs are needed.

### 2 · Start the workstation

Open a terminal **in the extracted folder containing `compose.yaml`**. This is your **host terminal**.

```sh
docker compose up -d
```

Allow several minutes for setup. The lab unpacks the evidence, verifies its integrity and checks that Volatility can read the capture. Check progress with

```sh
docker compose ps -a
```

| Service | Ready when | What it does |
|---|---|---|
| `prepare` | ✅ Exited (0) | Unpacks the evidence and Windows symbols |
| `check` | ✅ Exited (0) | Verifies hashes, file systems, tools and case storage |
| `novnc` | 🟢 Running | Connects your browser to the lab desktop |
| `autopsy` | 🟢 Running | Hosts the graphical examination workspace |

> [!TIP]
> **Exited (0) means success.** The first two jobs finish and close. A large RAM image can take several minutes to verify. If a job exits with another code, [check the logs](TROUBLESHOOTING.md#if-startup-fails) before continuing.

### 3 · Open your tools

**Browser** → [Launch Autopsy](http://127.0.0.1:18080/vnc.html). Click **Connect** if prompted. Wait until you can see the application window.

**Host terminal** → Open your forensic shell from the same folder.

```sh
docker compose run --rm --no-deps dfir
```

**Forensic shell** → Check the evidence and Volatility help.

```sh
ls -lh /evidence
vol -h
```

**Local files** → Double-click `CTF.html` and `TOOL-REFERENCE.html` in the extracted folder. Use a desktop browser. Both work offline. Opening the HTML files on GitHub shows their source code.

> [!NOTE]
> **Ready for class?** You should see Autopsy, five evidence files alongside the manifests, Volatility 3 help and the CTF warm-up. Save the questions for class. If you finish early, [shut down](#finish-and-return) and keep the extracted folder.

## How to play

Work in pairs. One person drives the tools while the other checks the evidence and records results. **Switch roles for the memory round.** Only enter the requested value. A PID needs digits, a filename needs its extension, and a time needs the requested UTC format.

| Round | Your task | Score |
|---|---|---:|
| 🧠 **Warm-up** | Make five quick decisions about volatile evidence, preservation, custody, hashes and network activity. | Practice |
| 💾 **01–10 · Disk** | Recover deleted files, carve an archive, compare hashes and find the code in a recovered picture. | 50 |
| 🧩 **11–20 · Memory** | Follow a process family, reconstruct its timeline and identify the tool that captured memory. | 50 |
| ⚡ **B1–B2 · Bonus** | Identify a listening socket and investigate a process in a second, older capture. | +10 |

**Hints and retries are free.** Open **Show hint** for a lead. Use the [tool reference](DFIR_TOOL_REFERENCE.md) for syntax. Prefer paper or a fillable form? Use [WORKSHEET.pdf](WORKSHEET.pdf) instead of the game. The [Markdown version](WORKSHEET.md) also has collapsible hints.

### Case 01 · What survived deletion?

Create a single-user case in Autopsy under `/cases`. Choose **Add Data Source → Disk Image or VM File**, select `/evidence/usb.E01` and use UTC. Start with **File Views → Deleted Files**. Add the second disk at flag 09 so your first count stays scoped to the USB.

| Evidence | Where to look |
|---|---|
| `usb.E01` | **Autopsy** for names, content, metadata and exports |
| `usb.img` | **The Sleuth Kit** for file system records and **Foremost** for signature carving |
| `secondary.img` | A separate disk with a deleted picture. Look beyond the filename. |

The E01 and raw image represent **one USB device**. Keep both ZIP recoveries so you can demonstrate whether they match.

### Case 02 · Who started the editor?

Switch to **Volatility 3** in the forensic shell. Begin with `/evidence/ransomcare4.raw`. Find the editor, trace its parent and compare creation and exit times. Watch for the collection tool’s own footprint.

| Evidence | Where to look |
|---|---|
| `ransomcare4.raw` | Windows system information, process lists, parent IDs, command lines and network records |
| `memory.raw` | Separate Cridex capture for B2. A process scan may find records the process list misses. |

The disk and memory cases are independent. A shared filename or a close timestamp alone cannot connect them.

## Finish and return

1. **Save your score.** Click **Save my results (.txt)** before refreshing or closing the game. Keep the file local. Be ready to explain one finding, its source and what it cannot prove.
2. **Save your work.** Put exports, notes and tool output under `/cases`. They appear in the local `cases` folder. Files elsewhere in the temporary shell may disappear when it closes.
3. **Close the case** in Autopsy. Type `exit` in the forensic shell. Back in the **host terminal**, run

   ```sh
   docker compose down
   ```

To return, run `docker compose up -d` in the same extracted folder and reopen the tools. If the lab is still running, just reopen the browser and forensic shell.

> [!WARNING]
> Treat recovered data as untrusted. Keep the evidence read-only, never run recovered files, and do not contact addresses found in the captures. Keep evidence and case data off public scanning and sharing services.

---

**Need help?** [Startup guide](START-HERE.txt) · [Troubleshooting](TROUBLESHOOTING.md) · [Tool reference](DFIR_TOOL_REFERENCE.md) · [Credits](ATTRIBUTION.md) · [Upstream license](UPSTREAM-LICENSE)
