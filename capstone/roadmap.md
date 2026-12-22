# Capstone deployment tracker

Check a milestone only after its acceptance evidence is recorded. Earlier practice is credited separately from the deployment and verification of the integrated capstone.

| Stage | Scope | Current status | Acceptance evidence |
|---|---|---|---|
| 1 | Infrastructure preparation | In progress | Current host inventory, address/route, free disk/RAM, SSH login, services and firewall baseline |
| 2 | Identity and access management | Directory isolation and setgid inheritance verified; direct membership and shared editing checks pending | Correct group membership, positive/negative file permissions tests and shared-file editing |
| 3 | Enterprise file server | Planned | Samba configuration validated; IT and Finance shares mapped; authorized writes and denied cross-department access |
| 4 | Container infrastructure | Planned | Docker test container; Compose deployment; volume persistence; restart verification |
| 5 | Network services | Planned | Internal DNS resolves selected lab names; Nginx returns expected HTTP response from approved client |
| 6 | IT helpdesk | Planned | GLPI login, asset entry, test ticket, assignment, resolution and knowledge base entry |
| 7 | Monitoring | Planned | Uptime checks; controlled outage detected, alert and recovery confirmed |
| 8 | Backup and recovery | Planned | Timestamped backups, verified copies, off-host storage and isolated file/application restore |
| 9 | Security hardening | Prior key/firewall exercises completed; final hardening pending | SSH key login verified before hardening, firewall review, supported updates, service audit and controlled reconnect |
| 10 | Automation and portfolio | Planned | Scripts/Ansible tested in lab; runbooks, incident records, final reboot and integrated acceptance test |

## Immediate checklist

- [ ] Create the project workspace on the Ubuntu host.
- [ ] Record fresh host/resource/network inventory.
- [ ] Confirm actual SSH authentication and connecting from Windows.
- [ ] Verify listening services and firewall rules.
- [x] Verify department directories, authorized file creation, cross-department denial and group inheritance.
- [ ] Record explicit group membership output and verify authorized shared-file editing.
- [ ] Close the open TCP/8080 troubleshooting case (or explicitly defer it with a documented reason).
- [ ] Validate router reservation if configured; support alone is not proof of an applied reservation.
- [ ] Begin Samba only after the baseline and access requirements are confirmed.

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
