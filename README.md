# Digital Forensics Lab

**Disk recovery and Windows memory analysis · Intermediate · v2**

A deleted archive turns up on removable media. Can you recover it two ways and prove the results agree? In a separate investigation, trace the process that launched a text editor and decide what an incident responder should collect next.

[Start here](START-HERE.txt) · [Interactive CTF](CTF.html) · [Challenge sheet](WORKSHEET.md) · [Fillable worksheet](WORKSHEET.pdf) · [Tool reference](DFIR_TOOL_REFERENCE.md) · [Troubleshooting](TROUBLESHOOTING.md)

## Before class

1. **Get the class ZIP.** In GitHub, sign in and open **Releases → Assets → Digital-Forensics-Lab-RC3.zip** or use the copy supplied by the instructor. A clone or GitHub's automatic source ZIP lacks the evidence. No Git or GitHub CLI installation is needed.
2. **Prepare your machine a day or two early.** Start Docker Desktop in Linux container mode or Docker Engine with Compose v2 or later. Allow 30 GB free on a local drive. Windows users can use PowerShell directly. Configure the Docker backend before class. On Apple Silicon, test linux/amd64 emulation in advance.
3. **Extract everything** to a writable folder outside cloud sync. Use a trusted copy and verify the supplied SHA-256 before extracting. Open a terminal in the folder containing `compose.yaml`. The first online start may download several GB. For USB setup, follow [the offline instructions](TROUBLESHOOTING.md#offline-kit) first.

## Start the lab

In the **host terminal** on Windows, macOS or Linux, run

```sh
docker compose up -d
```

Allow the checks to finish. The Windows pilot took nearly three minutes for validation alone. For a status check, use `docker compose ps -a`. Both **prepare** and **check** should show **Exited (0)**. **novnc** and **autopsy** should be running. Stop if verification fails.

Open **[Autopsy in your browser](http://127.0.0.1:18080/vnc.html)**. If prompted, click Connect. Wait for the application window. Keep the browser open.

In the same host terminal, start the **forensic shell**.

```sh
docker compose run --rm --no-deps dfir
```

Inside the shell, run `ls -lh /evidence` and `vol -h`. Check that the files below are visible and Volatility 3 responds. You are ready. Leave the lab running if class is about to begin.

## Investigate

Open **CTF.html** from the extracted folder in a desktop browser when class starts. Keep **TOOL-REFERENCE.html** in a second tab. The [fillable worksheet](WORKSHEET.pdf) is a fallback. Choose one format.

Work in pairs. Answer five practice questions, then solve 20 flags worth five points each. Two optional flags add up to ten bonus points. Swap roles at the memory round. Use the hints freely. Choose **Save my results** before refreshing or closing the tab. Keep results local and be ready to show one finding and its source.

| Evidence in /evidence | Use |
|---|---|
| usb.E01 and usb.img | Two representations of one USB device. Open the E01 in Autopsy and use the raw copy for recovery. |
| secondary.img | A separate disk for comparison. |
| ransomcare4.raw | Primary Windows memory investigation with Volatility 3. |
| memory.raw | Optional legacy Cridex exercise. |

Keep the investigations separate. The RAM and USB samples have no established relationship. Never execute recovered content, visit observed addresses or upload evidence. Keep the original files unchanged. Use **/cases** for exports, logs and working copies. In your local folder, these appear under **cases**. Only files in mounted storage survive the temporary shell.

## Finish and return

Close the Autopsy case and type `exit` in the forensic shell. Back in the host terminal, run

```sh
docker compose down
```

Keep the extracted folder. Return with `docker compose up -d` in that folder. If the lab is already running, just reopen the browser and forensic shell. Repeated startup can repeat integrity checks.

[Credits and handling](ATTRIBUTION.md) · [Upstream license](UPSTREAM-LICENSE)
