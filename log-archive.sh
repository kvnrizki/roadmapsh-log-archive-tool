#!/bin/bash
# log-archive.sh
# Usage: log-archive.sh <log_directory> [archive_directory]

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Usage: $0 <log_directory> [archive_directory]"
    exit 1
fi

LOG_DIR=$1
ARCHIVE_DIR=${2:-.}   # default to current directory if second arg not provided

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: log directory '$LOG_DIR' does not exist or is not a directory."
    exit 1
fi

mkdir -p "$ARCHIVE_DIR"

LOG_DIR_FORMATTED=${LOG_DIR//\//.}
LOG_DIR_FORMATTED=${LOG_DIR_FORMATTED#.}   # remove leading dot if path started with /
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_of_${LOG_DIR_FORMATTED}_${TIMESTAMP}.tar.gz"
LOG_FILE="${ARCHIVE_DIR}/archive_log.txt"

tar -czf "${ARCHIVE_DIR%/}/${ARCHIVE_NAME}" -C "$LOG_DIR" .
if [ $? -eq 0 ]; then
    MESSAGE="[$(date +"%Y-%m-%d %H:%M:%S")] Successfully archived logs ${LOG_DIR} to ${ARCHIVE_DIR%/}/${ARCHIVE_NAME}"
    echo "$MESSAGE"
    echo "$MESSAGE" >> "$LOG_FILE"
else
    MESSAGE="[$(date +"%Y-%m-%d %H:%M:%S")] Failed to archive logs from ${LOG_DIR}"
    echo "$MESSAGE"
    echo "$MESSAGE" >> "$LOG_FILE"
    exit 1
fi
