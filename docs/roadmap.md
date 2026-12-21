# Homelab roadmap

This tracker separates recorded accomplishments from planned work. Check an item only after completing it and verifying the result on the lab system.

## Completed

- [x] Linux CLI navigation and file management
- [x] File permission practice (`chmod 640`)
- [x] Installed and used `tree`
- [x] Created and located a configuration-file backup
- [x] Recovered Ubuntu filesystem and boot functionality
- [x] Inventoried the dedicated Ubuntu mini PC
- [x] Performed software cleanup, package upgrade, package-integrity checks and reboot
- [x] Completed and verified SCP file transfer
- [x] Verified department-based access restrictions with allowed and denied operations
- [x] Verified Wi-Fi status, DHCP default route, gateway/external IPv4 pings and DNS lookup

## Upcoming / verification required

| Lab | Deliverable / completion evidence |
|---|---|
| Backup restore | Separate restored copy verified against backup |
| Networking follow-up | Interface, route, pings and DNS already verified; HTTPS test and reservation check if applied remain |
| Host administration | Process, service, resource and log baseline |
| Secure SSH | Verified key-based login, scoped firewall and post-hardening reconnect |
| Docker Engine | Running local test container and successful HTTP request |
| Docker Compose | Reproducible Compose deployment and restart |
| Persistent storage | Data survives container recreation and is restored to a separate volume |
| Container troubleshooting | Stopped-service, port-conflict and HTTP-error incident records |
| Monitoring | Host metrics, systemd timer and failure/recovery health-check evidence |
| Backup and recovery | Verified checksums, off-host copy and isolated restore |
| Security and reboot | Listening-service audit and successful reboot validation |

## Documentation standard

Each completed project should record its objective, environment, commands actually used, expected and observed outcomes, troubleshooting, verification, and skills demonstrated. Illustrative commands must be distinguished from original transcripts.

Evidence must be reviewed before public upload. Never commit credentials, SSH private keys, personal device identifiers, unsanitized network information, raw backups, or confidential logs.
