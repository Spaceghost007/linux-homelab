# Stage 3 | Departmental file sharing with Samba

**December 22, 2026 · All six access tests passed.** I published two writable shares on Ubuntu, verified access from Windows and tested whether each fictional employee could open both shares.

[Capstone](README.md) · [Linux permissions](identity-access-management.md) · [Troubleshooting](troubleshooting.md#inc-004--smb-client-and-shell-commands) · [Backups](backups.md)

## Access test results

I ran these six checks against `localhost` using each employee’s Samba credentials. A denial counts as a pass only when the same account also authenticates successfully to its own share.

| Account | Share | Expected | Observed |
|---|---|---|---|
| Alice · IT | IT | Allow | Listed files, created `alice-test` and uploaded `access-test.txt` |
| Alice · IT | Finance | Deny | `NT_STATUS_ACCESS_DENIED` |
| James · IT | IT | Allow | Downloaded Alice’s 26-byte file and read `Samba access control test` |
| James · IT | Finance | Deny | `NT_STATUS_ACCESS_DENIED` |
| Bob · Finance | IT | Deny | `NT_STATUS_ACCESS_DENIED` |
| Bob · Finance | Finance | Allow | Listed the share and uploaded `finance-test.txt` (31 bytes) |

The first useful distinction came from Alice’s share listing. She could see the **name** Finance with `smbclient -L`. Opening Finance required a separate authorization check, which Samba denied.

## How the permissions work

The [local access exercise](identity-access-management.md) established `lab-it` and `lab-finance`. Both department directories had mode `2770`. The setgid bit passes the group to new entries. I also needed group write access on the files themselves. I found that local test files created with mode `0644` did not give teammates write access.

These are selected effective settings from `sudo testparm -s`, grouped by share. They omit unrelated global and printer settings.

```ini
[IT]
    path = /srv/homelab/it
    valid users = @lab-it
    read only = No
    create mask = 0660
    force create mode = 0660
    directory mask = 0770
    force directory mode = 0770

[Finance]
    path = /srv/homelab/finance
    valid users = @lab-finance
    read only = No
    create mask = 0660
    force create mode = 0660
    directory mask = 0770
    force directory mode = 0770
```

I compared the resulting objects with `sudo ls -la` and `sudo stat`. The masks apply when Samba creates an object. Existing files retained their earlier modes.

| Object | Owner | Group | Mode |
|---|---|---|---|
| `it/alice-test/` | alice | lab-it | `2770` |
| `it/access-test.txt` | alice | lab-it | `0660` |
| `it/new.txt` | alice | lab-it | `0660` |
| `finance/finance-test.txt` | bob | lab-finance | `0660` |

## Service and network checks

I checked each layer before attributing a client error to permissions. Commands and results below come from the lab screenshots. Addresses and system identifiers have been removed.

| Check | Observed result |
|---|---|
| `sudo testparm -s` | `Loaded services file OK.` and `ROLE_STANDALONE`. The initial output also warned that the NetBIOS name exceeded 15 characters. A later warning-free run was not captured. |
| `sudo systemctl restart smbd` followed by `sudo systemctl status smbd` | Enabled, active and reporting `smbd: ready to serve connections...` |
| `sudo ss -tlnp \| grep ':445'` | `smbd` listening on IPv4 and IPv6 sockets |
| `sudo ufw status verbose` | Default incoming deny. The initial SSH-only allowance was followed by TCP 22 and 445 allowances from the trusted IPv4 /24. |
| `smbclient -L localhost -U alice` | IT and Finance both listed. The SMB1 workgroup message did not prevent access. |
| `sudo smbstatus` | Separate local and remote Alice sessions on IT using `SMB3_11`. The encryption column showed `-`. |

## Reproducing the tests

Selected successful commands from the lab follow. Passwords were entered at the prompt. The creation and upload commands used disposable test names on the first run.

```bash
smbclient //localhost/IT -U alice -c 'mkdir alice-test; ls'
echo "Samba access control test" > /tmp/access-test.txt
smbclient //localhost/IT -U alice -c 'put /tmp/access-test.txt access-test.txt; ls'
sudo stat /srv/homelab/it/access-test.txt
```

```console
$ smbclient //localhost/IT -U james -c 'ls; get access-test.txt /tmp/james-read-test.txt'
$ cat /tmp/james-read-test.txt
Samba access control test
$ smbclient //localhost/Finance -U james -c 'ls'
tree connect failed: NT_STATUS_ACCESS_DENIED
```

```bash
smbclient //localhost/Finance -U bob -c 'ls'
echo "Finance access test successful" > /tmp/finance-test.txt
smbclient //localhost/Finance -U bob -c 'put /tmp/finance-test.txt finance-test.txt; ls'
sudo stat /srv/homelab/finance/finance-test.txt
```

The other two negative tests returned the same tree-connect denial.

```bash
smbclient //localhost/Finance -U alice
smbclient //localhost/IT -U bob -c 'ls'
```

## Windows client validation

From Windows File Explorer I opened `\\[SERVER]\IT`. The remote session on the server matched the client and showed Alice connected to IT. The following is a condensed view of selected `smbstatus` fields.

```text
Username  Machine        Protocol  Share
alice     [SERVER]       SMB3_11   IT
alice     [WORKSTATION]  SMB3_11   IT
```

File Explorer showed `new.txt`. On Ubuntu, `sudo stat /srv/homelab/it/new.txt` showed Alice as owner, the IT group, mode `0660` and **0 bytes**. This establishes file presence and ownership. A saved Windows edit still needs a content check on Ubuntu.

Windows also displayed “Access is denied.” The dialog omitted the share and username, so I used the explicit command-line tests above to document cross-department denials. Persistent drive mapping and a Windows Finance login remain unverified.

## Operational lessons

- Test share discovery, login and file operations separately. A list of share names says little about who can open each one.
- Check both the share policy and the underlying Linux directory. I kept the restrictions in place when the ordinary administrative shell received `Permission denied`.
- For repeatable SMB tests, pass commands through `-c` and specify both upload filenames. See the [unexpected file named ls](troubleshooting.md#inc-004--smb-client-and-shell-commands).
