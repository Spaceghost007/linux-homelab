# Capstone deployment tracker

Check a milestone only after its acceptance evidence is recorded. Earlier practice is credited separately from the deployment and verification of the integrated capstone.

| Stage | Scope | Current status | Acceptance evidence |
|---|---|---|---|
| 1 | Infrastructure preparation | In progress | Current host inventory, address/route, free disk/RAM, SSH login, services and firewall baseline |
| 2 | Identity and access management | Completed — department membership, isolation, group inheritance and shared editing verified | Correct group membership, positive/negative file permissions tests and shared-file editing |
| 3 | [Enterprise file server](samba.md) | Both shares deployed. All six SMB access checks passed. Windows IT session verified. | Confirm a Windows edit from Ubuntu and verify drive mappings before closing client acceptance. |
| 4 | Container infrastructure | Planned | Docker test container; Compose deployment; volume persistence; restart verification |
| 5 | Network services | Planned | Internal DNS resolves selected lab names; Nginx returns expected HTTP response from approved client |
| 6 | IT helpdesk | Planned | GLPI login, asset entry, test ticket, assignment, resolution and knowledge base entry |
| 7 | Monitoring | Planned | Uptime checks; controlled outage detected, alert and recovery confirmed |
| 8 | [Backup and recovery](backups.md) | Manual and timestamped copies verified on one disk | Isolated file and application restores, off-host storage and recovery evidence |
| 9 | Security hardening | Prior key/firewall exercises completed; final hardening pending | SSH key login verified before hardening, firewall review, supported updates, service audit and controlled reconnect |
| 10 | [Automation and portfolio](scripts/backup.sh) | Bash backup and log verified. Incident journal updated. | Scheduled execution, retention, Ansible, final reboot and integrated acceptance test |

## Immediate checklist

- [x] Create the project workspace on the Ubuntu host.
- [x] Record disk capacity, filesystem and available space.
- [ ] Refresh OS/kernel, memory, interface and route inventory.
- [x] Verify public-key login in SSH logs and confirm Windows alias access.
- [ ] Verify fresh client reconnect after the manager reload.
- [x] Check Samba listener and UFW rules for SSH and SMB.
- [ ] Complete the remaining listener and service audit.
- [x] Verify department directories, authorized file creation, cross-department denial and group inheritance.
- [x] Verify authorized shared-file editing.
- [x] Record explicit group membership output.
- [ ] Close the open TCP/8080 troubleshooting case (or explicitly defer it with a documented reason).
- [ ] Validate router reservation if configured; support alone is not proof of an applied reservation.
- [x] Validate Samba configuration and service startup. Test three accounts against two shares.
- [x] Correlate the Windows IT session with server-side ownership and permissions.
- [ ] Verify an edit saved from Windows by reading the content on Ubuntu.
- [x] Check manual and scripted backups, including file metadata, checksum comparison and logs.
- [ ] Verify a cron-triggered run and test seven-day retention.
- [ ] Restore a file away from the live shares and verify contents and permissions.
- [ ] Add a copy on separate storage and test recovery from it.

## Prior networking evidence

- [x] Windows-to-Ubuntu ping succeeded after a transient local connectivity incident.
- [x] Captured a TCP three-way handshake to SSH port 22.
- [x] DNS lookup succeeded using UDP and TCP on port 53.
- [x] Observed UFW active with a trusted-subnet SSH rule.
- [x] Observed a denied port-8080 TCP test while ICMP remained reachable.
- [ ] Capture and verify the DNS request and response in tcpdump.
- [ ] Reconcile current HTTP server status with the current firewall configuration.
- [ ] Save a test PCAP locally and read it back (do not publish the raw capture).

See the [identity and access management lab](identity-access-management.md) for actual permission test evidence.

See the [troubleshooting journal](troubleshooting.md) for observed evidence and limitations.
