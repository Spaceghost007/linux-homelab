# Ubuntu filesystem recovery

**Status:** Completed — earlier Ubuntu recovery exercise (November 2026).

## Incident

An Ubuntu system experienced a filesystem/boot problem and required recovery before normal use could continue.

## Objective

Restore boot functionality, then resume Linux administration practice.

## Recorded resolution and verification

The filesystem recovery exercise was completed and Ubuntu was able to boot successfully. Subsequent command-line labs were performed after recovery.

The original terminal transcript, exact error text, affected partition, and repair commands are not available in this portfolio. No specific repair command or root cause is invented.

## Follow-up diagnostic reference

For a future incident, these read-only commands can help gather evidence when the environment permits:

```bash
lsblk -f
df -h
journalctl -b -p err --no-pager
```

Capture the actual boot error, identify the correct filesystem and mount state, and back up important data when possible before attempting repairs. Never run a filesystem repair blindly against a mounted writable filesystem.

## Skills demonstrated

Linux recovery, incident troubleshooting, verification of service restoration, and returning a system to normal operation.

## Evidence to add if available

A redacted image of the recovery/error screen and the successful boot, with the exact commands and error details transcribed from the original session.
