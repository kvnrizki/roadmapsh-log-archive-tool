#!/bin/bash
# log-archive.sh
# This script archives log files from a specified directory into a compressed tar.gz file.
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_directory>"
    exit 1
fi
LOG_DIR=$1
LOG_DIR_FORMATTED=${LOG_DIR//\//.}
ARCHIVE_DIR="archived_logs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_of_${LOG_DIR_FORMATTED}_${TIMESTAMP}.tar.gz"
LOG_FILE="archive_log.txt"  
mkdir -p $ARCHIVE_DIR
tar -czf ${ARCHIVE_DIR}/${ARCHIVE_NAME} -C $LOG_DIR .
if [ $? -eq 0 ]; then
    MESSAGE="[$(date +"%Y-%m-%d %H:%M:%S")] Successfully archived logs ${LOG_DIR} to ${ARCHIVE_DIR}/${ARCHIVE_NAME}"
    echo "$MESSAGE"
    echo "$MESSAGE" >> $LOG_FILE
else
    MESSAGE="[$(date +"%Y-%m-%d %H:%M:%S")] Failed to archive logs from ${LOG_DIR}"
    echo "$MESSAGE"
    echo "$MESSAGE" >> $LOG_FILE
fi      
