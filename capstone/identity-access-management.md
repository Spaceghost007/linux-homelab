# Stage 2 — Identity and access management

**Status:** Completed — departmental isolation, membership, group inheritance and test-file collaboration verified. [Stage 3](samba.md) confirms the SMB creation defaults and cross-department restrictions.

## Business requirement

A fictional small business has IT and Finance employees. Departmental members must be able to create files in their own share while employees outside that department cannot enter it. Shared editing within a department is an additional collaboration requirement.

## Access policy

| Lab user | Department | Authorized directory | Restricted directory |
|---|---|---|---|
| Alice | IT | /srv/homelab/it | /srv/homelab/finance |
| James | IT | /srv/homelab/it | /srv/homelab/finance |
| Bob | Finance | /srv/homelab/finance | /srv/homelab/it |

## Verified terminal evidence

The following commands and selected output were transcribed from the actual capstone screenshot on December 22, 2026. Terminal prompts and live device identifiers are omitted. Employee names are fictional lab accounts.

```console
$ ls -ld /srv/homelab/it /srv/homelab/finance
drwxrws--- 2 root lab-finance 4096 Dec 21 21:08 /srv/homelab/finance
drwxrws--- 2 root lab-it      4096 Dec 21 21:08 /srv/homelab/it
```

Both directories had mode 2770 (setgid, owner/group full directory access, no access for others) and the correct owning group.

### Positive tests — file creation

```bash
sudo -u alice touch /srv/homelab/it/capstone-alice.txt
sudo -u james touch /srv/homelab/it/capstone-james.txt
sudo -u bob touch /srv/homelab/finance/capstone-bob.txt
```

All three commands returned without errors. Subsequent listings confirmed the files existed under their intended owners and groups.

### Negative tests — cross-department access

```console
$ sudo -u bob ls /srv/homelab/it
ls: cannot open directory '/srv/homelab/it': Permission denied
$ sudo -u alice ls /srv/homelab/finance
ls: cannot open directory '/srv/homelab/finance': Permission denied
$ sudo -u james ls /srv/homelab/finance
ls: cannot open directory '/srv/homelab/finance': Permission denied
```

### File ownership and inheritance

Selected observed file entries (timestamps and sizes omitted):

```text
-rw-r--r--  bob   lab-finance  capstone-bob.txt
-rw-r--r--  alice lab-it       capstone-alice.txt
-rw-r--r--  james lab-it       capstone-james.txt
```

Setgid inheritance worked. However, the created files have mode 0644, so group members have read permission but no write permission on one another's files. The restricted directory prevents direct traversal by other departments under the tested policy. Directory write permission is not the same as file write permission.

### Direct group membership audit

Observed output from `getent group lab-it lab-finance` (numeric GIDs omitted):

```text
lab-it: Alice and James (alice,james)
lab-finance: Bob (bob)
```

This confirms the intended lab group assignments.

## Acceptance test results

| Test | Observed result | Status |
|---|---|---|
| Department directories and ownership | Both correct groups; mode 2770 | Pass |
| Alice creates IT file | File exists | Pass |
| James creates IT file | File exists | Pass |
| Bob creates Finance file | File exists | Pass |
| Bob lists IT directory | Permission denied | Pass |
| Alice lists Finance directory | Permission denied | Pass |
| James lists Finance directory | Permission denied | Pass |
| Newly created files inherit group | Correct group on all three test files | Pass |
| Direct membership audit with getent | IT: alice,james; Finance: bob | Pass |
| Same-department editing | James appended to Alice's test file after mode changed to 0660; Alice read the text | Pass |

## Follow-up exercise — shared file collaboration

The permission change and same-department edit were verified in a follow-up screenshot. The following commands and output are the observed collaboration test.

```bash
sudo chmod 660 /srv/homelab/it/capstone-alice.txt
sudo -u james sh -c 'echo "IT collaboration test" >> /srv/homelab/it/capstone-alice.txt'
sudo -u alice cat /srv/homelab/it/capstone-alice.txt
```

**Observed output:**

```text
IT collaboration test
```

The same-department write test passed after enabling group write. Only the disposable test file was changed. Later Samba uploads in both shares showed mode 0660. James also read Alice’s uploaded file through SMB. The append test above ran locally on Ubuntu.

## Skills demonstrated

Linux account-based access testing, group ownership, directory permissions, setgid inheritance, least privilege, role-based access design and positive/negative authorization validation.
