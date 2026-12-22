# Linux homelab | Systems administration portfolio

I run a small-business IT lab on a dedicated Ubuntu mini PC. I use a Windows workstation to test what employees can do, then check the Linux service logs, file ownership and network connections to explain the results.

**Featured project · [Enterprise IT homelab](capstone/README.md)**

I configured IT and Finance shares for three lab users. All **six SMB access tests** matched the policy. I also wrote a Bash script that copied both departments to a timestamped local directory and verified the files with rsync.

[Access tests](capstone/samba.md#access-test-results) · [Backup script](capstone/scripts/backup.sh) · [Verification log](capstone/backups.md#scripted-run) · [Troubleshooting journal](capstone/troubleshooting.md)

## Skills demonstrated

| Area | What I did | Evidence |
|---|---|---|
| Linux administration | Managed files and permissions, inventoried a physical host, maintained APT packages and verified a reboot. | [Command line](projects/01-linux-cli-permissions.md) · [Host maintenance](projects/04-mini-pc-inventory-maintenance.md) |
| IT support and recovery | Diagnosed a boot failure from an initramfs prompt, worked through filesystem repairs and verified the root partition mounted after startup. | [Ubuntu recovery case](projects/03-ubuntu-recovery.md) |
| Networking | Checked Wi-Fi, DHCP routing and DNS over UDP/TCP. Used ARP, ICMP and a TCP handshake to investigate intermittent connectivity. | [Connectivity tests](projects/05-ssh-scp-and-networking.md) · [Packet analysis](capstone/troubleshooting.md#inc-002--intermittent-local-network-reachability) |
| Remote administration | Recovered SSH key access after a rebuild, checked authentication logs and socket activation, and transferred files with SCP. | [SSH audit](capstone/infrastructure-baseline.md#ssh-service-audit--recorded-evidence) · [SCP](projects/05-ssh-scp-and-networking.md) |
| Identity and permissions | Audited group membership, tested directory isolation and used setgid plus group-write permissions for collaboration. | [Local permission tests](capstone/identity-access-management.md) |
| File services and firewall | Configured Samba, checked systemd and TCP 445, verified LAN-scoped UFW rules, and matched Windows access to a server-side SMB session. | [Samba deployment](capstone/samba.md) |
| Backups and Bash | Progressed from copying configuration files to scripted backups with timestamps, logs, checksum comparison and error handling. | [First backup](projects/02-configuration-backup.md) · [rsync results](capstone/backups.md) |

## How I tested access

Alice and James share IT files. Bob works in Finance. I tested each account against **both** shares, including attempts that should fail. James downloaded a file Alice created and read the expected text. Samba denied his attempt to open Finance.

| Lab account | IT share | Finance share |
|---|---|---|
| Alice | Created a directory and uploaded a file | Denied |
| James | Downloaded and read Alice’s file | Denied |
| Bob | Denied | Uploaded a file |

These six checks ran with `smbclient` on Ubuntu. I also opened the IT share from Windows and confirmed Alice’s remote session with `smbstatus`.

## Lab environment

Lenovo ThinkCentre M93p · Intel Core i5-4570T · 8 GB RAM · 223.6 GiB SSD · Ubuntu with ext4 · Windows client on the same LAN

```mermaid
flowchart LR
    W[Windows client] -->|SSH and SMB| U[Ubuntu host with UFW]
    U --> S[Samba]
    S --> I[IT files]
    S --> F[Finance files]
    I --> B[Bash and rsync]
    F --> B
    B --> D[Verified copies on the same SSD]
```

## What remains

The backup script passed a manual run. Scheduling, retention, an isolated restore and a copy on separate storage remain open. A same-disk backup cannot recover data after failure of that disk. Container services, monitoring and further hardening are on the [capstone roadmap](capstone/roadmap.md).

[All lab milestones](docs/roadmap.md) · [Incident notes and open investigations](capstone/troubleshooting.md)

This portfolio documents personal lab experience for IT support and junior systems administration. Evidence includes selected terminal output and test results. I omit private network details, personal account identifiers and credentials. Alice, James and Bob are fictional lab users.
