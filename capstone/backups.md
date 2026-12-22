# Stage 8 | Backing up IT and Finance with Bash and rsync

**December 22, 2026 · Manual copy and scripted run verified.** I made an initial copy and a timestamped copy of the departmental shares. The checksum comparison reported no changes and returned exit code 0. Both copies are on the Ubuntu host’s only SSD. Recovery from disk failure requires another storage location.

[Backup script](scripts/backup.sh) · [Source shares](samba.md) · [Path troubleshooting](troubleshooting.md#inc-005--backup-script-path) · [Roadmap](roadmap.md)

## Storage and access

I used `lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS`, `df -h`, `sudo du -sh /srv/homelab/*` and `rsync --version` before copying the shares.

| What I checked | Recorded result |
|---|---|
| Disk and root filesystem | One 223.6 GiB disk, ext4 on `/dev/sda2`. Root showed 219G total, 16G used and 193G available. |
| Space allocated to the source directories | Finance 8.0K, IT 16K |
| Transfer scope | Six regular files totaling 79 bytes, plus the directory structure |
| Backup utility | rsync 3.5.2 with ACL and extended attribute support |

I kept the backup outside both Samba shares and restricted traversal of the parent directory to root. I verified `drwx------` and `root root` on `/backups/homelab`.

```bash
sudo mkdir -p /backups/homelab
sudo chown root:root /backups/homelab
sudo chmod 700 /backups/homelab
sudo ls -ld /backups/homelab
```

## Manual copy and verification

I previewed the file list with `-n` and checked that both departments were included before running the copy. The trailing slash on the source copies the contents into `initial/`.

```bash
sudo rsync -aHAXvn /srv/homelab/ /backups/homelab/initial/
sudo rsync -aHAXv /srv/homelab/ /backups/homelab/initial/
sudo tree -pug /backups/homelab/
sudo stat /srv/homelab/it/access-test.txt
sudo stat /backups/homelab/initial/it/access-test.txt
```

Archive mode preserves standard metadata. I requested hard links, ACLs and extended attributes with `-HAX`. I compared these fields directly for a sample file.

| Field | Original | Initial copy |
|---|---|---|
| Owner and group | alice / lab-it | alice / lab-it |
| Mode | `0660` | `0660` |
| Size | 26 bytes | 26 bytes |
| Modified time, server local | 01:33:47.016277993 | 01:33:47.016277993 |

The two files had distinct inodes. The backup listing also showed the setgid bit and the intended owning group on each departmental directory. I did not separately inspect individual ACL entries.

Selected terminal output from the verification pass follows.

```console
$ sudo rsync -aHAXnci /srv/homelab/ /backups/homelab/initial/
$ echo "Exit code: $?"
Exit code: 0
```

I checked **both** the exit status and the absence of itemized changes. A dry run can complete successfully while displaying differences. This comparison checks the source entries against the backup. It does not flag extra destination-only files or prove that a restore will succeed.

## Scripted run

The [Bash script](scripts/backup.sh) reproduces the lab code from the exercise. It matches the recorded file size of 1,309 bytes. A byte-for-byte comparison with the host copy is still outstanding.

The script checks privileges and source directories, creates a timestamped destination, records rsync output and checks the copy. It exits with an error if verification reports changes. A failed run may leave a partial directory. I check the completion entry in the log before using a copy.

These commands ran from `~/enterprise-capstone/scripts` on Ubuntu. They assume the root-owned backup parent exists and the two lab source paths have been checked.

```bash
bash -n backup.sh
echo "Exit code: $?"
chmod 750 backup.sh
sudo ./backup.sh
sudo tree -pug /backups/homelab/
sudo tail -30 /var/log/homelab-backup.log
```

The syntax check returned 0. The log included the following lines from the manual launch.

```text
[2026-12-22 01:59:50] Starting departmental backup.
[2026-12-22 01:59:50] Backup completed and verified successfully.
[2026-12-22 01:59:50] Backup location: /backups/homelab/backup-2026-12-22_01-59-50
```

The final listing showed nine directories and twelve files across the backup root and both copies.

```text
/backups/homelab/
├── initial/
│   ├── finance/
│   └── it/
└── backup-2026-12-22_01-59-50/
    ├── finance/
    └── it/
```

## Remaining acceptance tests

- [ ] Install a root-owned copy of the reviewed script, schedule it and capture a run initiated by cron.
- [ ] Preview seven-day retention against test directories and protect the initial copy before enabling cleanup.
- [ ] Restore to an isolated path and compare file contents, owner, group, permissions and ACLs. Check access with authorized and unauthorized users.
- [ ] Add an off-host copy when separate storage is available and repeat the restore test.
