#!/bin/bash

# System Monitoring Script
# Author: Alam

ALERT_EMAIL="admin@example.com"
CPU_THRESHOLD=80
MEMORY_THRESHOLD=85
DISK_THRESHOLD=90

check_cpu() {
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    CPU_USAGE=${CPU_USAGE%.*}
    
    if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
        echo "ALERT: CPU usage is ${CPU_USAGE}% (threshold: ${CPU_THRESHOLD}%)"
        return 1
    fi
    echo "CPU usage: ${CPU_USAGE}% - OK"
    return 0
}

check_memory() {
    MEMORY_USAGE=$(free | grep Mem | awk '{printf("%.0f", $3/$2 * 100.0)}')
    
    if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
        echo "ALERT: Memory usage is ${MEMORY_USAGE}% (threshold: ${MEMORY_THRESHOLD}%)"
        return 1
    fi
    echo "Memory usage: ${MEMORY_USAGE}% - OK"
    return 0
}

check_disk() {
    DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | cut -d'%' -f1)
    
    if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
        echo "ALERT: Disk usage is ${DISK_USAGE}% (threshold: ${DISK_THRESHOLD}%)"
        return 1
    fi
    echo "Disk usage: ${DISK_USAGE}% - OK"
    return 0
}

main() {
    echo "=== System Health Check - $(date) ==="
    
    ALERTS=0
    
    check_cpu || ((ALERTS++))
    check_memory || ((ALERTS++))
    check_disk || ((ALERTS++))
    
    if [ "$ALERTS" -gt 0 ]; then
        echo "Total alerts: $ALERTS"
        exit 1
    else
        echo "All systems normal"
        exit 0
    fi
}

main "$@"
