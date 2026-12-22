# Dedicated Ubuntu mini PC: inventory and system maintenance

**Status:** Completed — initial inventory and maintenance; periodic revalidation is ongoing.  
**Recorded:** December 2026.

## Objective

Move beyond a virtual machine and administer a real, dedicated Linux host while tracking its resource constraints and maintaining package integrity.

## Environment (dated baseline)

| Component | Recorded specification |
|---|---|
| Hardware | Lenovo ThinkCentre M93p |
| CPU | Intel Core i5-4570T, 2 cores / 4 threads |
| RAM | 8 GB |
| Physical disk | Approximately 223.6 GB |
| Ubuntu root partition | Approximately 36 GB at initial inventory |
| Operating system | Ubuntu 22.04.2 reported before maintenance; version should be rechecked |
| Network | Wi-Fi, DHCP |

Network identifiers, account names and device-specific identifiers are intentionally omitted. Capacity and versions are recorded observations from the initial inventory, not live readings.

## Work completed

- Inspected hardware, operating system, storage and network configuration.
- Identified the comparatively small Ubuntu root partition as a constraint for future container images and backups.
- Removed Mysterium from the host.
- Performed Ubuntu package maintenance and upgrade.
- Verified package integrity and successfully rebooted the machine.

## Actual maintenance issue: unexpected package configuration prompt

While installing the `tree` utility during Linux practice, an unexpected package configuration screen appeared. The saved screenshot shows the following headings / message:

```text
Package configuration
Configuring myst
You have to accept terms and conditions to install this software
```

The dialog was for Mysterium (not the `tree` utility). This was an unexpected installation/configuration prompt, not a documented APT error code. The screenshot alone does not establish why the existing package was being configured.

**Resolution:** Mysterium was subsequently removed, Ubuntu was upgraded, package integrity was verified, and the machine rebooted successfully, as recorded in the homelab maintenance notes. The exact removal/upgrade transcript is not available.

**Lesson learned:** Read unfamiliar package configuration prompts before continuing. Identify pending package operations and review changes rather than blindly accepting an unrelated service's terms.

## Actual storage baseline

The post-recovery desktop terminal photograph includes this selected line from `df -h`:

```text
/dev/sda9  36G  16G  19G  45%  /
```

This dated observation explains why root partition capacity should be tracked before adding containers and backups. After a fresh installation, the [capstone storage check](../capstone/backups.md#storage-and-access) showed a different root partition, `/dev/sda2`, with 193G available.

## Representative verification commands

These commands are a safe reference for refreshing the baseline; they are not presented as a historical terminal transcript.

```bash
cat /etc/os-release
uname -r
lscpu
free -h
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS
df -h /
uptime
sudo dpkg --audit
sudo apt-get check
```

A healthy package check should report no unresolved dependency errors; `dpkg --audit` should have no outstanding package issues. Recheck disk usage before installing new services.

## Outcome

The dedicated Ubuntu host was inventoried, maintained and rebooted successfully. This establishes the foundation for remote administration and container labs.

## Skills demonstrated

Hardware and OS inventory, Linux package management, software removal, system maintenance, dependency verification, storage assessment and post-maintenance validation.
