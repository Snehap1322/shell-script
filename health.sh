#!/bin/bash

LOG_FILE="health.log"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

check_disk() {

    usage=$(df -P "$1" | awk 'NR==2 {gsub("%","",$5); print $5}')

    if [ "$usage" -ge 80 ]
    then
        log "WARNING: $1 disk usage is ${usage}%"
    else
        log "SUCCESS: $1 disk usage is ${usage}%"
    fi
}

log "Server health check started"

for path in / /home
do
    check_disk "$path"
done

log "Server health check completed"
