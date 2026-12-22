# Configuration-file backup

**Status:** Completed — creation and location verification; restore validation is pending.  
**Environment:** Ubuntu Linux.

## Objective

Practice protecting a configuration file by keeping a separate copy in a dedicated backup directory.

## Work completed

- Organized a practice configuration file at `docker/compose.yaml`.
- Created the corresponding backup at `backups/compose.yaml.bak`.
- Used the directory tree to confirm that both files were present.

This was a Linux file-management exercise; the existence of a file named `compose.yaml` is not evidence that Docker or Compose was deployed.

## Reproduction / demonstration

From the directory containing the original practice files:

```bash
tree -L 2
ls -l docker/compose.yaml backups/compose.yaml.bak
```

## Actual directory and configuration evidence

The recorded `ls -R` command from the practice directory showed the following relevant entries (unrelated entries omitted):

```console
$ ls -R
.:
backups  configs  containers  docker  logs  scripts

./backups:
compose.yaml.bak  configs  server.conf.bak

./docker:
compose.yaml
```

A separate terminal screenshot shows the actual practice configuration entered:

```console
$ cat compose.yaml
services
  web:
    image: nginx
```

The screenshot's top-level `services` line has no visible colon. This is preserved as captured, not silently corrected or presented as valid Compose YAML. File presence is verified; YAML validation and execution were not part of this exercise.

## Next verification: non-destructive restore

These steps are a proposed follow-up, not a claim of work already performed. Use an isolated directory rather than overwriting a working file.

```bash
restore_dir=$(mktemp -d)
cp backups/compose.yaml.bak "$restore_dir/compose.yaml"
cmp backups/compose.yaml.bak "$restore_dir/compose.yaml" &&
  echo 'Restored copy matches backup'
diff -u backups/compose.yaml.bak docker/compose.yaml
```

A successful `cmp` confirms the restored copy matches the backup. A difference from the original may be expected if it was edited after the backup.

## Outcome and skills

The original file and backup were both confirmed present. This demonstrates basic configuration-file protection, directory organization and verification. The configuration-file restore and checksum test remain open. A separate [departmental backup lab](../capstone/backups.md) later verified a local copy with rsync checksums.
