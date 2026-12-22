# Stage 1 — Infrastructure preparation

**Baseline in progress.** The table below tracks the evidence collected so far. The procedure also includes checks that still need to be run.

## Business requirements

- A fictional IT department (Alice and James) and Finance department (Bob).
- The administrator manages the Ubuntu host securely from a Windows client.
- Departmental membership grants access only to its own restricted shared directory.
- Service access is tested from the intended client, not just locally on the server.
- Approved changes are documented; recovery procedures are tested before the project is marked complete.

The employee names are fictional lab identities. The personal administrative account and live network identifiers are intentionally omitted.

## Known environment from prior lab work

| Item | Previously observed |
|---|---|
| Host | Lenovo ThinkCentre M93p |
| RAM | 8 GB installed |
| Storage | Kingston nominal 240 GB SSD, approximately 224 GiB usable device size |
| Root filesystem | ext4; a fresh-install screenshot showed about 194 GiB available |
| Network | Wi-Fi connected; IPv4 address obtained via DHCP |
| SSH | Public-key access recovered and the configured Windows alias reported working |
| Firewall | UFW active, default incoming deny and outgoing allow; trusted local subnet permitted on TCP 22 |
| Departments | IT and Finance groups and directories tested in the earlier lab; recheck current state |

These facts are historical observations, not current live measurements.

## December 22 update

The project workspace contained `configs/`, `docs/`, `evidence/` and `scripts/`. I verified [department membership](identity-access-management.md), [Samba and the LAN rules](samba.md#service-and-network-checks), and the [storage available for backups](backups.md#storage-and-access).

## Implementation procedure

### 1. Create a local workspace

On Ubuntu (run as the normal administrator account):

```bash
mkdir -p "$HOME/enterprise-capstone"
cd "$HOME/enterprise-capstone"
mkdir -p docs evidence configs scripts
ls -l
```

Keep actual outputs on the lab host. Sanitized extracts can be added to the public documentation.

### 2. Inventory the host

```bash
hostnamectl
free -h
df -h /
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS
ip -br -4 addr
ip route
```

Record OS/kernel, RAM, root capacity, filesystem, active interface, default route and addressing method. Redact machine IDs, hostnames and live private addresses before publication.

### 3. Review services and access controls

```bash
sudo ss -tulnp
sudo ufw status numbered
getent group lab-it lab-finance
ls -ld /srv/homelab/it /srv/homelab/finance
```

Record actual output before changing configuration. An absent group or directory indicates that the corresponding identity-management step needs to be repeated. Do not assume missing service listeners are caused by a firewall.

### 4. Verify Windows-to-Ubuntu SSH

In Windows PowerShell, substitute the server's verified local IPv4 address for the example value:

```powershell
$ServerIP = "192.0.2.10"
Test-NetConnection $ServerIP -Port 22
ssh homelab
```

The IP shown here is a documentation-only example, not the live lab address. Use the SSH alias only if its existing configuration points to your verified LAN host. Test-NetConnection checks transport reachability; it does not by itself establish that SSH authentication succeeds.

### 5. Capture the baseline

| Validation | Expected | Observed in current capstone |
|---|---|---|
| Host inventory | Ubuntu host and expected capacity | Disk verified at 223.6 GiB with 193G free on ext4. Fresh OS/kernel and memory readings pending. |
| Active interface and route | Valid LAN address and default route | LAN address and Windows SMB path confirmed. Refresh interface and default route. |
| Firewall | Active with required narrow access rules | Incoming deny with TCP 22 and 445 allowed from the trusted IPv4 subnet |
| SSH TCP connectivity | Successful client TCP test | Earlier TCP 22 success recorded. Fresh post-reload test pending. |
| SSH authentication | Successful authorized login | Verified: server logs show accepted public-key authentication and sessions opened; fresh reconnect after manager reload pending |
| Department groups | IT and Finance present | Verified with getent. IT includes Alice and James. Finance includes Bob. |
| Directory permissions | Intended owners/groups and mode | Verified: both departmental directories mode 2770; authorized file creation and cross-department denial passed |

### SSH service audit — recorded evidence

The server status screenshot showed the following sanitized excerpts:

```text
ssh.service - OpenBSD Secure Shell server
Active: active (running)
TriggeredBy: ssh.socket
Accepted publickey for [LAB-ADMIN] from [CLIENT-IP] ...
session opened for user [LAB-ADMIN] ...
```

The running service was socket-triggered, and multiple successful public-key authentication events were recorded. The service unit was marked disabled, which does not by itself indicate failed startup when socket activation is used. The screenshot also displayed a warning that SSH unit definitions had changed on disk. A subsequent screenshot confirmed `systemctl is-active ssh.socket` returned `active` and `systemctl is-enabled ssh.socket` returned `enabled`. The manager reload and a fresh client reconnect have not been independently verified. No SSH password authentication or startup policy change is claimed.

See the [identity and access management lab](identity-access-management.md) for departmental access test results. The file server is running. Complete the remaining inventory, reconnect and service review checks before closing the baseline.
