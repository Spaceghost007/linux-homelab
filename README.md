# Linux Homelab | Systems Administration Portfolio

Hands-on Linux systems administration, networking, security and troubleshooting projects. This is an ongoing personal homelab documenting practical work toward IT Support and Junior Systems Administrator roles.

## Homelab environment

**Dedicated Ubuntu host:** Lenovo ThinkCentre M93p · Intel Core i5-4570T · 8 GB RAM · approximately 224 GB physical storage.

The lab started with foundational Linux exercises and progressed to a dedicated physical mini PC for Linux administration and networking. Docker, service monitoring, backup recovery and security hardening are planned next.

```mermaid
flowchart LR
    A[Client computer] -- Trusted LAN --> B[Ubuntu mini PC]
    A <-- SCP file transfer --> B
    B -. Planned .-> C[Docker services]
    B -. Planned .-> D[Monitoring and backups]
```

## Featured project: Enterprise IT Homelab Capstone

**In progress — infrastructure preparation.** Building a simulated small-business IT environment with departmental access control, Samba, containerized services, monitoring, helpdesk, backups, security and automation. Prior lab evidence is distinguished from pending capstone deployment and acceptance tests.

- [Capstone overview and architecture](capstone/README.md)
- [Deployment roadmap and acceptance criteria](capstone/roadmap.md)
- [Troubleshooting journal](capstone/troubleshooting.md)

## Projects

| Project | Status | Skills |
|---|---|---|
| [Linux CLI, filesystem and permissions](projects/01-linux-cli-permissions.md) | Completed | Bash, navigation, chmod, directory structure |
| [Configuration-file backup](projects/02-configuration-backup.md) | Completed: copy and location verification | File management, backup organization |
| [Ubuntu filesystem recovery](projects/03-ubuntu-recovery.md) | Completed | Troubleshooting, boot recovery |
| [Mini PC inventory and maintenance](projects/04-mini-pc-inventory-maintenance.md) | Completed | System inventory, APT, package integrity, reboot validation |
| [SSH/SCP and networking](projects/05-ssh-scp-and-networking.md) | SCP and network checks verified; hardening in progress | Secure file transfer, DNS, connectivity, DHCP |

## Featured troubleshooting and validation

These project write-ups now include selected actual command outputs and errors transcribed from saved lab screenshots.

| Case | Evidence | Outcome |
|---|---|---|
| [Ubuntu boot recovery](projects/03-ubuntu-recovery.md) | Filesystem inconsistency, `fsck` status 4, unsuccessful first command and repair excerpts | Boot restored; root partition mounted |
| [Access-control testing](projects/01-linux-cli-permissions.md#actual-access-control-test-december-2026) | Actual `Permission denied` output for cross-department access | Verified deny cases and permitted Finance operation |
| [Unexpected package prompt](projects/04-mini-pc-inventory-maintenance.md#actual-maintenance-issue-unexpected-package-configuration-prompt) | Actual `Configuring myst` dialog | Unwanted package later removed; host maintained and rebooted |
| [Network diagnostics](projects/05-ssh-scp-and-networking.md#actual-network-validation-december-2026) | Gateway and internet pings with 0% packet loss; DNS response | Connectivity and name resolution verified at test time |
| [Configuration backup](projects/02-configuration-backup.md#actual-directory-and-configuration-evidence) | Actual `ls -R` and configuration output | Original and backup locations verified |

## Technical skills demonstrated

- Linux filesystem navigation, file management and permissions.
- Ubuntu troubleshooting and successful system recovery.
- Physical host inventory and resource assessment.
- Package installation, updates, software removal and integrity checks.
- SCP file transfer and verification.

## Next milestones

- [ ] Validate backup restoration, remaining network checks and host services.
- [ ] Verify SSH authentication and harden remote access.
- [ ] Deploy Docker and Docker Compose services.
- [ ] Test persistent storage and troubleshoot container issues.
- [ ] Implement monitoring, off-host backups and recovery drills.
- [ ] Verify security controls and service recovery after reboot.

See the [full progress roadmap](docs/roadmap.md) for verification criteria.

## How this portfolio is maintained

Project notes distinguish completed work from proposed exercises, and recorded outcomes from example commands. Sensitive network information and credentials are excluded. Where original terminal evidence is unavailable, the write-up states that limitation rather than inventing a transcript.

This portfolio represents personal hands-on lab experience, not paid systems administration employment.
