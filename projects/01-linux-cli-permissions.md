# Linux CLI, filesystem and permissions

**Status:** Completed — foundational Linux practice (Nov–Dec 2026)  
**Environment:** Ubuntu Linux; initial learning environment, before moving the lab to a dedicated mini PC.

## Objective

Build the command-line skills needed to navigate a Linux host, manage files and directories, interpret ownership and permissions, and install a utility through APT.

## Work completed

- Navigated Linux directories and practiced creating, inspecting and managing files.
- Created a directory structure for configuration files and backups.
- Installed and used the `tree` utility to inspect the structure.
- Practiced setting file permissions with `chmod 640` and confirmed the exercise.

## Reproduction / demonstration

The following is a sanitized, repeatable example of the skills practiced (not a verbatim terminal transcript). It creates a fresh temporary directory and leaves existing files untouched.

```bash
lab_dir=$(mktemp -d)
cd "$lab_dir"
mkdir docker backups
printf 'Example configuration\n' > docker/compose.yaml
cp docker/compose.yaml backups/compose.yaml.bak
chmod 640 docker/compose.yaml
ls -l docker/compose.yaml
stat -c '%a %A %n' docker/compose.yaml
tree -L 2
```

For a regular file, mode 640 means:

| Owner | Group | Everyone else |
|---|---|---|
| Read + write (6) | Read only (4) | No access (0) |

Expected permission display: `-rw-r-----`. Directories have different traversal requirements: execute permission permits traversal.

## Actual access-control test (December 2026)

The following command and output excerpts are transcribed from a saved terminal screenshot; the shell prompt is omitted to protect host/account identifiers. The test accounts and lab paths are preserved.

```console
$ sudo -u bob ls /srv/homelab/it
ls: cannot open directory '/srv/homelab/it': Permission denied
$ sudo -u bob touch /srv/homelab/finance/bob.txt
$ sudo -u alice ls /srv/homelab/finance
ls: cannot open directory '/srv/homelab/finance': Permission denied
```

| Test | Observed result | Interpretation |
|---|---|---|
| Bob lists IT directory | Permission denied | Cross-department access is blocked |
| Bob creates a file in Finance | Command returned without an error | Allowed operation; file existence can be independently checked with `ls -l` |
| Alice lists Finance directory | Permission denied | Cross-department access is blocked |

These access-denied responses were **expected validation results**, not faults requiring permissions to be relaxed. They demonstrate least privilege and testing as a non-administrative user. The exact group membership and permission-setting commands are not visible in this screenshot.

## Verification and outcome

The permission exercise was completed, and the directory tree was checked to show the configuration file and its backup. This foundational exercise was confirmed in the lab notes; selected later access-control outputs are reproduced above.

## Skills demonstrated

Linux CLI, filesystem navigation, file management, permissions, directory organization, package installation, least privilege and multi-user access-control testing.

## Evidence to capture next

A sanitized screenshot of `ls -l`, `stat` and `tree -L 2` from the repeatable exercise. Remove usernames, hostnames and unrelated paths before publishing.
