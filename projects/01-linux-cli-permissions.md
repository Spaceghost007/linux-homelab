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

## Verification and outcome

The permission exercise was completed, and the directory tree was checked to show the configuration file and its backup. This is a summary of the recorded exercise; raw terminal output is not published here.

## Skills demonstrated

Linux CLI, filesystem navigation, file management, permissions, directory organization and package installation.

## Evidence to capture next

A sanitized screenshot of `ls -l`, `stat` and `tree -L 2` from the repeatable exercise. Remove usernames, hostnames and unrelated paths before publishing.
