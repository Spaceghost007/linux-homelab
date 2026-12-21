# Remote access and secure file transfer

**Status:** SCP transfer completed and verified; SSH hardening and network reservation verification remain open.  
**Environment:** Dedicated Ubuntu mini PC and a second device on a trusted local network.

## Objective

Operate a Linux host remotely and transfer files using secure copy (SCP) rather than relying on physical access to the server.

## Recorded work

- Practiced SCP file transfer in the Ubuntu homelab.
- Confirmed that the transfer worked and verified its result.
- Confirmed that the router supports IP reservations. This records a capability of the router, not proof that a reservation was applied or tested.

A working SCP transfer demonstrates an authenticated SSH transport. The exact authentication method and server firewall settings have not been independently documented here.

## Reproduction / demonstration

The following examples are illustrative, not the exact historical commands. Replace the example user and host with your own values. Keep SSH reachable only from the trusted local network.

From a client with OpenSSH installed:

```bash
ssh labuser@lab-server.example.test
```

From the client's terminal, use a small non-sensitive test file:

```bash
printf 'Homelab file transfer test\n' > transfer-test.txt
scp transfer-test.txt labuser@lab-server.example.test:~/transfer-test.txt
sha256sum transfer-test.txt
ssh labuser@lab-server.example.test 'sha256sum ~/transfer-test.txt'
```

Expected: the transfer succeeds and the SHA-256 hashes match. The historical transfer was verified, but a checksum comparison is a proposed reproducible verification method, not a recorded historical result.

## Related networking skills

DHCP assigns addresses to clients; a DHCP reservation makes a chosen client receive a consistent address without requiring a manual static configuration on that client. DNS resolves hostnames to addresses. Remote connectivity should be tested after an address change.

## Remaining work

- [ ] Capture redacted evidence of SSH service status and successful client login.
- [ ] Confirm the authentication method, then configure and test passphrase-protected key authentication before changing password-login settings.
- [ ] Review firewall scope and verify trusted-LAN access.
- [ ] If a reservation is configured, reconnect and verify the assigned address.
- [ ] Capture a new transfer's matching checksums.

Do not expose SSH to the internet through router port forwarding. Never include actual passwords, private keys, home-network addresses or client device identifiers in this public repository.

## Skills demonstrated

SCP, remote file transfer, SSH-based connectivity, verification and basic DHCP concepts.
