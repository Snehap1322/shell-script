#!/bin/bash

LOG_FILE="package.log"

log() {
    echo "$(date '+%F %T') -$1" | tee -a "$LOG_FILE"
}

validate() {
    if [ "$?" -ne 0 ]
    then 
    log "$2 is Failure"

else 
log "$2 is success"
fi
}

if [ "$(id -u)" -ne 0 ]
then
log "WARNING: Please run this script as root user"
exit 1
fi

log "nginx installation script started"

dnf list installed nginx > /dev/null 2>&1
if [ "$?" -ne 0 ]
then
log "nginx is not installed, installing nginx"

dnf install nginx -y
validate $? "nginx installation"
else
log "nginx is already installed"
fi
log "nginx installation script completed"

