#!/bin/bash

# System Cleanup Automation Script
# Author: Alam

set -e

LOG_FILE="/var/log/cleanup.log"
BACKUP_DIR="/backup/logs"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

cleanup_logs() {
    log_message "Starting log cleanup..."
    
    # Clean logs older than 30 days
    find /var/log -name "*.log" -type f -mtime +30 -exec rm -f {} \;
    find /var/log -name "*.gz" -type f -mtime +30 -exec rm -f {} \;
    
    # Clean journal logs
    journalctl --vacuum-time=30d
    
    log_message "Log cleanup completed"
}

cleanup_temp() {
    log_message "Cleaning temporary files..."
    
    # Clean /tmp files older than 7 days
    find /tmp -type f -atime +7 -delete 2>/dev/null || true
    
    # Clean package cache
    if command -v apt &> /dev/null; then
        apt autoremove -y
        apt autoclean
    elif command -v yum &> /dev/null; then
        yum autoremove -y
        yum clean all
    fi
    
    log_message "Temporary files cleanup completed"
}

backup_important_logs() {
    log_message "Backing up important logs..."
    
    mkdir -p "$BACKUP_DIR"
    
    # Backup critical logs
    cp /var/log/auth.log* "$BACKUP_DIR/" 2>/dev/null || true
    cp /var/log/syslog* "$BACKUP_DIR/" 2>/dev/null || true
    
    log_message "Log backup completed"
}

main() {
    log_message "=== System Cleanup Started ==="
    
    backup_important_logs
    cleanup_logs
    cleanup_temp
    
    # Display disk usage
    df -h
    
    log_message "=== System Cleanup Completed ==="
}

main "$@"
