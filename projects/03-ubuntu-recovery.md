# Incident case study: Ubuntu filesystem recovery

**Status:** Resolved — Ubuntu boot restored (November 2026).  
**Impact:** The personal Ubuntu system could not boot normally and dropped to the initramfs recovery shell.

## 1. Original symptom and error

Selected lines transcribed from the original boot-screen photograph:

```text
/dev/sda9 contains a file system with errors, check forced.
Inodes that were part of a corrupted orphan linked list found.

/dev/sda9: UNEXPECTED INCONSISTENCY; RUN fsck MANUALLY.
        (i.e., without -a or -p options)
fsck exited with status code 4
The root filesystem on /dev/sda9 requires a manual fsck
```

**Interpretation:** The filesystem check encountered unresolved inconsistencies, and the startup process halted rather than proceeding with the root filesystem in that state.

## 2. Unsuccessful initial attempt

The actual next recovery-screen photograph contains this command and response:

```console
(initramfs) fsck -f /dev/sda
fsck from util-linux 2.37.2
fsck: error 2 (No such file or directory) while executing fsck.ext2 for /dev/sda
```

The boot error named the partition `/dev/sda9`, but this command targeted the entire disk `/dev/sda`. It also reported that the filesystem checker could not be executed. The screenshot does not conclusively identify why the checker failed. This command should not be copied as a repair procedure.

## 3. Repair and diagnosis

A later photograph of the filesystem check shows several entries being repaired and further consistency checks. Selected actual lines:

```text
1849147 was part of the orphaned inode list.  FIXED.
1855677 was part of the orphaned inode list.  FIXED.
1856278 was part of the orphaned inode list.  FIXED.
```

The same screen showed allocation-count discrepancies and repair prompts. One visible example:

```text
Free blocks count wrong for group #32 (9214, counted=12248).
Fix<y>? yes
```

Some prompts on the captured screen were declined, and others accepted. This image documents repairs in progress, not proof that every inconsistency was resolved at that moment. The exact command used for the later check and the underlying cause of the filesystem corruption are not established by the available screenshots.

## 4. Verification

Ubuntu later booted successfully. A subsequent saved photograph shows a working Ubuntu desktop terminal and the output of `df -h`, including:

```text
Filesystem   Size  Used Avail Use% Mounted on
/dev/sda9     36G   16G   19G  45% /
```

This confirms the root partition was mounted and the operating system was usable after recovery. It is not a full disk-health or filesystem-integrity certification.

## 5. Lessons learned

- Read boot errors carefully and identify the correct filesystem, not just its physical disk.
- Distinguish the symptom, unsuccessful attempt, evidence of repair and successful service restoration.
- Before a future repair, verify the device and mount state, protect important data if possible and avoid repairing a mounted writable filesystem.
- Record precise errors, actions and actual results rather than relying on assumptions.

**Skills demonstrated:** Linux startup troubleshooting, recovery-shell use, filesystem diagnostic interpretation, incident documentation and post-recovery verification.

**Evidence note:** These are selected, human-transcribed excerpts of saved boot/recovery and post-recovery photographs. Private prompts and unrelated details are excluded. The complete repair transcript is not available.
