#!/bin/bash

# Automated Backup Script
# Author: Alam

BACKUP_SOURCE="/home"
BACKUP_DEST="/backup"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="backup_${DATE}.tar.gz"
RETENTION_DAYS=7

create_backup() {
    echo "Creating backup: $BACKUP_NAME"
    
    mkdir -p "$BACKUP_DEST"
    
    tar -czf "${BACKUP_DEST}/${BACKUP_NAME}" \
        --exclude="*.tmp" \
        --exclude="*.cache" \
        --exclude=".git" \
        "$BACKUP_SOURCE"
    
    if [ $? -eq 0 ]; then
        echo "Backup created successfully: ${BACKUP_DEST}/${BACKUP_NAME}"
        echo "Size: $(du -h "${BACKUP_DEST}/${BACKUP_NAME}" | cut -f1)"
    else
        echo "Backup failed!"
        exit 1
    fi
}

cleanup_old_backups() {
    echo "Cleaning up backups older than $RETENTION_DAYS days..."
    
    find "$BACKUP_DEST" -name "backup_*.tar.gz" -type f -mtime +$RETENTION_DAYS -delete
    
    echo "Cleanup completed"
}

verify_backup() {
    echo "Verifying backup integrity..."
    
    if tar -tzf "${BACKUP_DEST}/${BACKUP_NAME}" > /dev/null 2>&1; then
        echo "Backup verification successful"
    else
        echo "Backup verification failed!"
        exit 1
    fi
}

main() {
    echo "=== Backup Process Started - $(date) ==="
    
    create_backup
    verify_backup
    cleanup_old_backups
    
    echo "=== Backup Process Completed - $(date) ==="
}

main "$@"
