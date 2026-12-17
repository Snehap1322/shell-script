#!/bin/bash
LOG_FILE="deploy.log"

log() {
    echo "$(date '+%F %T') -$1" | tee -a "$LOG_FILE"
}

validate() {
    if [ "$?" -ne 0 ]
    then 
    log "$2... FAILURE"
    exit 1
else
log "$2... SUCCESS"
fi
}

check_file() {
    if [ -f "devops-app/$file" ]
    then 
    log "$1 file exists"
else 
    log "$1 file does not exist"
    return 1
fi
}

log "Deployment validation started "

failed=0

for file in app.sh config.txt deploy.sh
do
  if !  check_file "$file"
    then
    failed=1
  fi
done

if [ "$failed" -eq 0 ]
 then 
  log "All required file exists, ready for deployment"

 else
  log "Deployment validation failed, do not deploy"
  
exit 1
fi


