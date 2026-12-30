# Evidence Hunt | Student worksheet

Analyst(s) ____________________  Case folder ____________________

Record short answers and the command, file path or screenshot that supports each one. Use your own evidence. Submit this worksheet and requested outputs to the instructor. Do not submit images or recovered archives.

| ID | Challenge | Points | Answer / evidence |
|---|---|---:|---|
| A1 | Which five evidence files pass SHA-256? Does E01 verification pass? | 5 | |
| A2 | Why do the raw and E01 file hashes differ? What does a matching hash leave unproven? | 5 | |
| B1 | In Autopsy, how many deleted regular files appear? Name two. | 5 | |
| B2 | Find the confidential project text. Name the client, original path and one timestamp with its type/zone. | 5 | |
| B3 | Export that text. Record the export path. | 5 | |
| C1 | Find the deleted ZIP. Give file system, label, original path and metadata address. | 5 | |
| C2 | Recover the ZIP by metadata and by carving. Do bytes match? Record SHA-256, archive test, member name/size and both paths. | 10 | |
| C3 | What can carving lose? Name one reason recovery might fail. | 5 | |
| D1 | Inspect secondary.img. Name its file system and deleted filename. Why is it a separate source? | 5 | |
| E1 | Cridex: give OS/capture time, process counts from list and scan, and one PID/PPID. Does a scan-only record prove hiding? | 5 | |
| E2 | RansomCare: identify OS/build, architecture, system time and evidence of symbol resolution. | 5 | |
| E3 | Compare process list and scan counts. Which executable merits investigation? Give PID and explain why scan-only records need corroboration. | 8 | |
| E4 | Trace the process of interest's parent and child. Give names and PIDs. | 7 | |
| E5 | What command lines are available for the target and child? Find the acquisition command line. Note any missing data. | 7 | |
| E6 | Find one flagged memory region. Give PID, range and protection. Does it belong to the target or child? What can it prove? | 8 | |
| E7 | Build a three-event UTC timeline. Cite the plugin and one uncertainty. | 5 | |
| F1 | In three sentences, report a disk finding, a memory finding and an authorized follow-up. Keep the cases separate. | 5 | |

**Bonus (+5)** Check network memory records for the target or child. Give one observed record and explain the limits of attribution.

## Start

Create a case in Autopsy under `/cases` and add `/evidence/usb.E01`. Use UTC. Review deleted files and export to `/cases`. Use the forensic terminal for disk checks, carving and memory analysis. Save outputs under a new folder in `/cases`.

If Cridex scanning fails, use RansomCare for E1 and label the alternate. An empty linked list on Cridex is possible. Ask for a tool-level hint if needed. Never execute recovered content.
