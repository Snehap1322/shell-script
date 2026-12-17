#!/bin/bash

SOURCE="myapp"
BACKUP_DIR="backups"
LOG_FILE="backup.log"

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')

log() {
    echo "$(date '+%F %T') - $1" | tee -a "$LOG_FILE"
}

backup() {

    local file="$1"
    local destination="$BACKUP_DIR/${file}_${TIMESTAMP}_$$.tar.gz"

    if [ -d "$file" ]
    then
        log "Starting backup of $file"

        tar -czf "$destination" "$file" >> "$LOG_FILE" 2>&1

        if [ $? -eq 0 ]
        then
            log "Backup successful: $destination"
        else
            log "Backup failed: $file"
            return 1
        fi
    else
        log "ERROR: Source folder does not exist"
        return 1
    fi
}

mkdir -p "$BACKUP_DIR" || exit 1

log "Backup script started"

if backup "$SOURCE"
then
    log "Backup script completed successfully"
else
    log "Backup script failed"
    exit 1
fi






