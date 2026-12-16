#!/bin/bash
log_file="health.log"

log() {
    echo "$(date '+%F %T') -$1" | tee -a "$log_file"
}

check_disk() {
    usage=$(df -P "$1" | awk NR==2 {gsub{"%", " ", $5}; print $5})
    if [ "usage" -ge 85 ]
    then 
    log "WORRNING: Disk is almost full ($usage%)"
    else
    log "Disk usage is ok ($usage%)"
    fi
}

log "server health check started"

for path in / /home
do 
check_disk "$path"
done

log "server health check completed"

