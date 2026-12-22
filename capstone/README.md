# Enterprise IT Homelab Capstone

**Current results** · Department permissions and all six Samba access tests passed. I verified remote IT access from Windows and ran a Bash backup with a checksum comparison. Scheduled runs and recovery testing remain open.

[Access matrix](samba.md#access-test-results) · [Backup results](backups.md) · [Bash source](scripts/backup.sh) · [Deployment tracker](roadmap.md)

A hands-on systems administration project simulating the IT infrastructure of a small business with IT and Finance departments. The objective is to build, operate, secure and recover shared services on a dedicated Linux host, then verify them from a Windows workstation.

This is a personal learning environment, not a production deployment or professional employment.

## Environment

| Component | Role |
|---|---|
| Lenovo ThinkCentre M93p | Dedicated Ubuntu infrastructure host |
| Intel Core i5-4570T, 8 GB RAM | Host compute resources |
| Kingston 240 GB SATA SSD | Local system and application storage |
| Ubuntu | Linux host OS; fresh installation completed |
| Lenovo ThinkPad T490s | Windows client for remote administration and access tests |
| Trusted local network | Private lab connectivity; addresses and device identifiers redacted |

Services will be introduced incrementally to fit the host's available resources. The design is intentionally single-host; hardware redundancy and high availability are outside the current scope.

## Architecture

Solid lines show services used in the lab. Dotted lines show planned work.

```mermaid
flowchart TD
    W[Windows workstation]
    L[Trusted local network]
    H[Ubuntu infrastructure host]
    W --> L --> H
    H --> S[SSH and Samba]
    H --> F[UFW and security controls]
    H -. Planned .-> C[Docker and Compose]
    C -. Planned .-> N[Nginx intranet]
    C -. Planned .-> G[GLPI helpdesk]
    C -. Planned .-> M[Uptime Kuma]
    H -. Planned .-> D[Internal DNS service]
    H --> B[Bash and rsync on local SSD]
    B -. Planned .-> R[Off-host copy and restore drill]
    H -. Planned .-> A[Ansible]
```

I checked the SSH authentication logs, confirmed that Samba was listening on TCP 445 and reviewed UFW rules for ports 22 and 445. I used a Windows client to test remote file access and local SMB clients to test each department’s permissions.

## Project documentation

- [Deployment roadmap and acceptance criteria](roadmap.md) — progress and testable milestones.
- [Infrastructure preparation](infrastructure-baseline.md) — inventory, validation and the initial implementation procedure.
- [Identity and access management](identity-access-management.md) — verified departmental isolation, group inheritance and same-department shared editing.
- [Samba file server](samba.md) — effective configuration, authorized writes, denied connections and Windows session verification.
- [Local backup automation](backups.md) — manual and scripted runs, metadata comparison and log excerpts.
- [Troubleshooting journal](troubleshooting.md) — actual observed results and open incidents.
- [Lab documentation template](lab-template.md) — reusable format for upcoming service deployments.

## Prior practical work

The capstone builds on evidence from the existing portfolio:

- [Linux CLI and departmental permissions](../projects/01-linux-cli-permissions.md)
- [Configuration-file backup](../projects/02-configuration-backup.md)
- [Ubuntu recovery](../projects/03-ubuntu-recovery.md)
- [Host inventory and maintenance](../projects/04-mini-pc-inventory-maintenance.md)
- [SSH, SCP and networking](../projects/05-ssh-scp-and-networking.md)

The previous exercises are foundational evidence, not proof that every control is currently installed or compliant after the Ubuntu reinstall. Revalidate before recording capstone completion.

## Safety and documentation

Keep services on the trusted LAN; do not configure internet-facing port forwarding for this project. Before committing screenshots, logs or configuration examples, replace live network details, machine identifiers, personal account names, credentials, tokens and any private data. Keep raw packet captures and backups off the public repository. Record actual outcomes separately from expected outputs and never invent evidence.

## Project success criteria

- Departmental employees can access authorized shares but cannot access other departments' restricted resources.
- Approved services are reachable from the Windows workstation; unauthorized access tests fail as intended.
- Container applications can be deployed reproducibly and preserve required data.
- Monitoring detects a controlled failure and recovery.
- Backups are restored and verified in an isolated location.
- Security configuration, troubleshooting steps and verification results are documented.
- The infrastructure can be recovered after a controlled reboot.
