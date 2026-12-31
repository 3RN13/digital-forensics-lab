# Evidence hunt · Digital forensics CTF

20 flags × 5 points. Enter only the value, without a flag wrapper. Hints are free. Save proof under /cases for the debrief. Never run recovered files.

Pair __________  Case __________  Score ____ / 100  Bonus ____ / 10

[Offline game](CTF.html) · [Fillable PDF](WORKSHEET.pdf) · [Tool reference](DFIR_TOOL_REFERENCE.md)

## Warm-up · Before you open the evidence

Choose one answer per question. Practice only. Your score is separate from the 100-point lab.

**W1 · A laptop is about to lose power. Which source is most likely to disappear?**

- A. A saved event log
- B. The contents of RAM
- C. A browser history database

<details><summary>Hint</summary>

Think about which storage depends on power.

</details>

**W2 · You need to image a seized USB drive. What prevents writes to the source?**

- A. A validated write blocker
- B. A hash calculated afterward
- C. An encrypted destination

<details><summary>Hint</summary>

Which control acts while the drive is connected?

</details>

**W3 · Two analysts exchange a drive. Which record tracks who held it and when?**

- A. The file system timeline
- B. The image verification log
- C. The chain of custody

<details><summary>Hint</summary>

Follow the physical item from person to person.

</details>

**W4 · Your working copy matches the trusted SHA-256 of the original. What follows?**

- A. The capture includes every relevant artifact
- B. The copy matches the reference bytes with high confidence
- C. The original owner created every file

<details><summary>Hint</summary>

Separate integrity from completeness and authorship.

</details>

**W5 · A host connects to an outside IP on TCP 443. What can you report from that alone?**

- A. The host sent a particular document
- B. A specific user initiated the session
- C. A connection was observed to that endpoint

<details><summary>Hint</summary>

Which facts come directly from the connection record?

</details>



## USB and second disk

Open usb.E01 in Autopsy. Use usb.img for raw analysis. Switch to secondary.img at 09.

**01 · What is the SHA-256 of usb.img?**  
Flag ___________________________

<details><summary>Hint</summary>

Hash the raw file itself. Paste all 64 hex characters.

</details>

**02 · What volume label is on the USB?**  
Flag ___________________________

<details><summary>Hint</summary>

Look at the boot sector in the file system summary.

</details>

**03 · How many deleted regular files are on this USB?**  
Flag ___________________________

<details><summary>Hint</summary>

In Autopsy, filter Deleted Files to usb.E01 before adding another source.

</details>

**04 · Which client is named in the deleted project text?**  
Flag ___________________________

<details><summary>Hint</summary>

Read the Client line in the deleted text under Documents. Include the suffix.

</details>

**05 · What is the deleted ZIP’s metadata address?**  
Flag ___________________________

<details><summary>Hint</summary>

Use the number next to the archive in the deleted directory listing.

</details>

**06 · At what byte offset does the carved ZIP start?**  
Flag ___________________________

<details><summary>Hint</summary>

Carve ZIPs from usb.img. Check File Offset in the audit log. Enter digits only.

</details>

**07 · What filename is inside the carved ZIP?**  
Flag ___________________________

<details><summary>Hint</summary>

List the members without extracting them. Include the extension.

</details>

**08 · What are the first 12 hex characters of the recovered ZIP’s SHA-256?**  
Flag ___________________________

<details><summary>Hint</summary>

Recover it again by metadata. Compare both full hashes before entering the prefix.

</details>

**09 · What file system is on secondary.img?**  
Flag ___________________________

<details><summary>Hint</summary>

Add the second image as its own source. Inspect its file system details.

</details>

**10 · What code is printed inside the deleted picture?**  
Flag ___________________________

<details><summary>Hint</summary>

Preview the deleted JPEG on secondary.img or carve it. Keep the hyphens.

</details>

## RansomCare memory

Swap roles. Use Volatility 3 on ransomcare4.raw. All times are UTC.

**11 · What is the Windows kernel build number?**  
Flag ___________________________

<details><summary>Hint</summary>

Check system information. Take the final five digits of Major/Minor.

</details>

**12 · What PID belongs to notepad.exe?**  
Flag ___________________________

<details><summary>Hint</summary>

Check the process list, including rows with an exit time.

</details>

**13 · Which PID launched that editor?**  
Flag ___________________________

<details><summary>Hint</summary>

Read the editor’s PPID column. Use the process tree to cross-check.

</details>

**14 · What is the parent executable’s filename?**  
Flag ___________________________

<details><summary>Hint</summary>

Match the PID from 13 to an image name. Include the extension.

</details>

**15 · Which PID is one generation above that executable?**  
Flag ___________________________

<details><summary>Hint</summary>

Follow the parent link once more. Confirm it leads to the Windows shell.

</details>

**16 · How many seconds did the editor’s parent run?**  
Flag ___________________________

<details><summary>Hint</summary>

Subtract its creation time from its exit time. Enter a whole number.

</details>

**17 · When did the editor exit in UTC?**  
Flag ___________________________

<details><summary>Hint</summary>

Use the editor’s exit column. Enter HH:MM:SS only.

</details>

**18 · Which executable wrote the RAM image?**  
Flag ___________________________

<details><summary>Hint</summary>

Find the command line containing ransomcare4.raw. Enter the full EXE filename.

</details>

**19 · What PID belongs to the acquisition tool?**  
Flag ___________________________

<details><summary>Hint</summary>

Match the collector’s command line to its process row.

</details>

**20 · Which scan-only PID has an exit time later than SystemTime?**  
Flag ___________________________

<details><summary>Hint</summary>

Compare the process list and pool scan. Check both extra rows against the RAM clock.

</details>

## Bonus flags

Use RansomCare for B1 and the separate Cridex image for B2.

**B1 · Which local IPv4 address listens on TCP port 139 for PID 4?**  
Flag ___________________________

<details><summary>Hint</summary>

In RansomCare network records, find the listener. Enter only the dotted address.

</details>

**B2 · In memory.raw, what PID is recorded for reader_sl.exe?**  
Flag ___________________________

<details><summary>Hint</summary>

Switch to the Cridex sample. Scan process structures if the process list is empty.

</details>

## Finish

Keep the results local. Be ready to show both ZIP recoveries and point to the parent and child in memory. Keep the disk and memory cases separate.
