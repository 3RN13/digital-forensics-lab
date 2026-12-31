# Evidence hunt · 100 points

One sheet per pair. Enter short answers plus a source path, command or output reference. Keep long hashes and logs in /cases and cite the filename. Swap roles at 08. Keep this sheet for the debrief.

Analysts __________  Case __________  UTC date __________

In Autopsy, create a single-user case under /cases. Add /evidence/usb.E01 as a disk image using UTC. Use the raw USB for terminal recovery. Refer to [tool syntax](DFIR_TOOL_REFERENCE.md). Never execute recovered content.

## 01 · Custody and copy (10 points)

Give secondary.img an ID. Make a working image of it under /cases. Record UTC, who handed it to whom, purpose, both paths, tool and SHA-256 result. Label any simulated transfer.

Answer and source __________________________________________

## 02 · Live endpoint (5 points)

An authorized team finds an unlocked, encrypted laptop. What would you preserve before power loss? Give one reason and one collection side effect to log.

Answer and source __________________________________________

## 03 · Trust the source (5 points)

Locate the USB E01 integrity result. Why can the raw and E01 file hashes differ even when both represent the same device?

Answer and source __________________________________________

## 04 · Deleted document (5 points)

In Autopsy, count deleted USB files. Export the confidential text. Give client, original path, export location and one labeled timestamp. What time does it fail to establish?

Answer and source __________________________________________

## 05 · Directory record (10 points)

On usb.img identify the file system, volume label and deleted ZIP path. Recover it by metadata. Give its address, byte size and output path.

Answer and source __________________________________________

## 06 · Carve it again (10 points)

Carve the same archive from raw bytes. Give its byte offset, member name and size. Compare both recoveries and record a full SHA-256. What context did carving lose?

Answer and source __________________________________________

## 07 · Second device (10 points)

Add secondary.img to the same Autopsy case. Give its file system and displayed deleted filename. What part of the name is uncertain? Why is this a second source?

Answer and source __________________________________________

## 08 · Capture context (5 points)

On ransomcare4.raw, report the kernel build, architecture and system time in UTC. What output shows symbols resolved?

Answer and source __________________________________________

## 09 · Who launched the editor? (10 points)

Trace notepad.exe back two generations. Report names and PIDs in parent-to-child order. How long did its immediate parent run? Give one reason to investigate.

Answer and source __________________________________________

## 10 · Collector footprint (5 points)

Find the memory acquisition process and its command line. What arguments can you recover for the editor and its parent? Distinguish missing data from an empty command.

Answer and source __________________________________________

## 11 · Reconstruct the sequence (10 points)

Record three dated UTC events for the process family. Cite a plugin for each. State one ordering or attribution limit. Keep the USB timeline separate.

Answer and source __________________________________________

## 12 · Brief the next analyst (15 points)

Write three sentences. Give a USB finding with evidence, an independent memory finding with confidence and a limitation, then a specific follow-up that could test your interpretation.

Answer and source __________________________________________

## Extra challenge

Optional +5 | Check network records in RAM for the editor or parent. Cite one row, assess attribution and name a network source that could corroborate it.

Discuss one claim with the group. No file upload is required.
