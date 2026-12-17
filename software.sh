#!/bin/bash
LOG_FILE="software.log"

log() {
echo "$(date '+%F %T') -$1" | tee -a "$LOG_FILE"
}

#check installation result
validate() {
    if [ "$1" -ne 0 ]
    then
    log "$2... FAILURE"
    exit 1
else
log "$2... SUCCESS"
fi
}

#check root user
if [ "$(id -u)" -ne 0 ]
then 
log "WARNING: Please run as root"
exit 1
fi

#function to install software
install_package() {

local package="$1"

if dnf list installed "$package" > /dev/null 2>&1
then 
log "$package is already installed"
else
log "installing $package"
dnf install "$package" -y
validate $? "$package installation"
fi
}

log "software installation started"
for package in git curl wget
do 
install_package "$package"
done
log "software installation completed"






