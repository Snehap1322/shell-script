#!/bin/bash

LOG_FILE="installation.log"

exec >> "$LOG_FILE" 2>&1

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1"
}


validate() {
    if [ "$1" -ne 0 ]
    then
        log "$2... FAILURE"
        exit 1
    else
        log "$2... SUCCESS"
    fi
}


if [ "$(id -u)" -ne 0 ]
then
    log "ERROR: Please run as root"
    exit 1
fi

log "Script started"


if dnf list installed git > /dev/null 2>&1
then
    log "Git is already installed"
else
    log "Installing Git"
    dnf install git -y
    validate $? "Git installation"
fi

log "Script completed"


