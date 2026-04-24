#!/bin/bash
set -euo pipefail

LOCAL_DIR="/Volumes/Santiago/Music/"
REMOTE_DEST="gdrive:MusicBackup"
BW_LIMIT="10M"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/logs"
LOG_FILE="${LOG_DIR}/backup_$(date +%Y-%m-%d).log"

mkdir -p "${LOG_DIR}"
echo "---" >> "${LOG_FILE}"
echo "Backup started at $(date)" >> "${LOG_FILE}"

rclone sync "${LOCAL_DIR}" "${REMOTE_DEST}" \
  --bwlimit "${BW_LIMIT}" \
  --log-file="${LOG_FILE}" \
  --log-level INFO \
  --stats 1m

echo "Backup completed or terminated at $(date)" >> "${LOG_FILE}"
echo "---" >> "${LOG_FILE}"
