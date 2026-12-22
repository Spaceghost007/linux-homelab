# Remote access and secure file transfer

**Status:** SCP transfer and IPv4 connectivity/DNS checks completed; SSH hardening, HTTPS test and reservation verification remain open.  
**Environment:** Dedicated Ubuntu mini PC and a second device on a trusted local network.

## Objective

Operate a Linux host remotely and transfer files using secure copy (SCP) rather than relying on physical access to the server.

## Recorded work

- Practiced SCP file transfer in the Ubuntu homelab.
- Confirmed that the transfer worked and verified its result.
- Confirmed that the router supports IP reservations. This records a capability of the router, not proof that a reservation was applied or tested.

The original SCP test did not capture the authentication method. Later [server logs](../capstone/infrastructure-baseline.md#ssh-service-audit--recorded-evidence) confirmed SSH public-key authentication. The [firewall review](../capstone/samba.md#service-and-network-checks) recorded trusted-subnet rules for SSH and SMB.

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

## Actual network validation (December 2026)

Selected excerpts from saved terminal screenshots; local addresses, Wi-Fi network name and account/host prompts are intentionally omitted or replaced.

```console
$ ip -br -4 addr
lo       UNKNOWN   127.0.0.1/8
wlp2s0   UP        [LAN-IP]/24

$ nmcli device status
DEVICE  TYPE      STATE         CONNECTION
wlp2s0  wifi      connected     [SSID redacted]
eno1    ethernet  unavailable   --
lo      loopback  unmanaged     --

$ ip route
default via [GATEWAY] dev wlp2s0 proto dhcp metric 600
```

The default route was learned by DHCP over Wi-Fi. Ethernet was unavailable in this observed session.

### Gateway and internet tests

```text
Gateway ping summary:
4 packets transmitted, 4 received, 0% packet loss, time 3004ms
rtt min/avg/max/mdev = 2.002/3.425/5.577/1.315 ms
```

```console
$ ping -c 4 1.1.1.1
...
4 packets transmitted, 4 received, 0% packet loss, time 3005ms
rtt min/avg/max/mdev = 15.781/27.264/55.074/16.118 ms
```

### DNS lookup

```console
$ resolvectl query example.com
example.com: 2606:4700:10::6814:179a -- link: wlp2s0
             2606:4700:10::ac42:93f3 -- link: wlp2s0
             172.66.147.243            -- link: wlp2s0
             104.20.23.154            -- link: wlp2s0

-- Information acquired via protocol DNS in 46.1ms.
```

| Check | Observed result |
|---|---|
| Wi-Fi interface | UP / connected |
| Local gateway | 4/4 replies; average 3.425 ms |
| External IPv4 connectivity | 4/4 replies; average 27.264 ms |
| DNS for example.com | IPv4 and IPv6 records returned |

These results verify local connectivity, external IPv4 reachability and DNS lookup at the time of the test. They do not prove continuous availability, HTTPS connectivity or IPv6 end-to-end reachability. The DNS screenshot does not identify which upstream resolver answered the request. The actual SCP terminal transcript was not located, so that outcome remains based on the user-confirmed successful transfer.

## Related networking skills

DHCP assigns addresses to clients; a DHCP reservation makes a chosen client receive a consistent address without requiring a manual static configuration on that client. DNS resolves hostnames to addresses. Remote connectivity should be tested after an address change.

## Verification checklist

- [x] Capture redacted evidence of SSH service status and successful client login.
- [ ] Confirm key passphrase protection and test a fresh connection after the pending manager reload before changing password-login settings.
- [x] Review firewall scope and verify trusted-LAN access.
- [ ] If a reservation is configured, reconnect and verify the assigned address.
- [ ] Capture a new transfer's matching checksums.

Do not expose SSH to the internet through router port forwarding. Never include actual passwords, private keys, home-network addresses or client device identifiers in this public repository.

## Skills demonstrated

SCP, remote file transfer, SSH-based connectivity, verification and basic DHCP concepts.
