#!/usr/bin/env bash

# Enterprise Homelab Backup Script
# Back up IT and Finance departmental shares

set -euo pipefail
umask 077

# Define variables
SOURCE="/srv/homelab"
BACKUP_ROOT="/backups/homelab"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
DESTINATION="$BACKUP_ROOT/backup-$DATE"
LOG_FILE="/var/log/homelab-backup.log"

# Verify administrative privileges
if [ "$EUID" -ne 0 ]; then
    echo "Error: Run this script with sudo."
    exit 1
fi

# Logging function
log_message() {
    echo "[$(date '+%F %T')] $1" | tee -a "$LOG_FILE"
}

# Record unexpected failures
trap 'log_message "ERROR: Backup failed at line $LINENO."' ERR

log_message "Starting departmental backup."

# Verify source directories
if [[ ! -d "$SOURCE/it" || ! -d "$SOURCE/finance" ]]; then
    log_message "ERROR: Department directory missing."
    exit 1
fi

# Create timestamped backup directory
mkdir "$DESTINATION"

# Execute backup
rsync -aHAXv "$SOURCE/" "$DESTINATION/" >> "$LOG_FILE" 2>&1

# Verify backup integrity
CHANGES=$(rsync -aHAXnci "$SOURCE/" "$DESTINATION/" 2>> "$LOG_FILE")

if [[ -n "$CHANGES" ]]; then
    printf '%s\n' "$CHANGES" >> "$LOG_FILE"
    log_message "ERROR: Backup verification failed."
    exit 1
fi

log_message "Backup completed and verified successfully."
log_message "Backup location: $DESTINATION"

exit 0
