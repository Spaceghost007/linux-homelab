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

## Projects

| Project | Status | Skills |
|---|---|---|
| [Linux CLI, filesystem and permissions](projects/01-linux-cli-permissions.md) | Completed | Bash, navigation, chmod, directory structure |
| [Configuration-file backup](projects/02-configuration-backup.md) | Completed: copy and location verification | File management, backup organization |
| [Ubuntu filesystem recovery](projects/03-ubuntu-recovery.md) | Completed | Troubleshooting, boot recovery |
| [Mini PC inventory and maintenance](projects/04-mini-pc-inventory-maintenance.md) | Completed | System inventory, APT, package integrity, reboot validation |
| [SSH/SCP and networking](projects/05-ssh-scp-and-networking.md) | SCP verified; hardening in progress | Secure file transfer, remote access, DHCP concepts |

## Technical skills demonstrated

- Linux filesystem navigation, file management and permissions.
- Ubuntu troubleshooting and successful system recovery.
- Physical host inventory and resource assessment.
- Package installation, updates, software removal and integrity checks.
- SCP file transfer and verification.

## Next milestones

- [ ] Validate backup restoration, network configuration and host services.
- [ ] Verify SSH authentication and harden remote access.
- [ ] Deploy Docker and Docker Compose services.
- [ ] Test persistent storage and troubleshoot container issues.
- [ ] Implement monitoring, off-host backups and recovery drills.
- [ ] Verify security controls and service recovery after reboot.

See the [full progress roadmap](docs/roadmap.md) for verification criteria.

## How this portfolio is maintained

Project notes distinguish completed work from proposed exercises, and recorded outcomes from example commands. Sensitive network information and credentials are excluded. Where original terminal evidence is unavailable, the write-up states that limitation rather than inventing a transcript.

This portfolio represents personal hands-on lab experience, not paid systems administration employment.
