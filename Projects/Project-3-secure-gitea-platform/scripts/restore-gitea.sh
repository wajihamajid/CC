#!/usr/bin/env bash
set -euo pipefail

BACKUP_BUCKET="${BACKUP_BUCKET:-project3-gitea-dev-backups-0ae20837}"
AWS_REGION="${AWS_REGION:-ap-southeast-2}"
GITEA_DIR="/opt/gitea"
TMP_DIR="/tmp/gitea-restore"

mkdir -p "${TMP_DIR}"

if [[ $# -ge 1 ]]; then
  BACKUP_KEY="$1"
else
  LATEST_FILE=$(aws s3 ls "s3://${BACKUP_BUCKET}/backups/" --region "${AWS_REGION}" | sort | tail -n 1 | awk '{print $4}')
  if [[ -z "${LATEST_FILE}" ]]; then
    echo "ERROR: No backup archives found in s3://${BACKUP_BUCKET}/backups/"
    exit 1
  fi
  BACKUP_KEY="backups/${LATEST_FILE}"
fi

LOCAL_ARCHIVE="${TMP_DIR}/$(basename "${BACKUP_KEY}")"

echo "[$(date -u)] Downloading s3://${BACKUP_BUCKET}/${BACKUP_KEY}..."
aws s3 cp "s3://${BACKUP_BUCKET}/${BACKUP_KEY}" "${LOCAL_ARCHIVE}" --region "${AWS_REGION}"

echo "[$(date -u)] Stopping Gitea container..."
docker compose -f "${GITEA_DIR}/docker-compose.yml" stop gitea

echo "[$(date -u)] Replacing Gitea data directory with backup contents..."
rm -rf "${GITEA_DIR}/data"
mkdir -p "${GITEA_DIR}/data"
tar -xzf "${LOCAL_ARCHIVE}" -C "${GITEA_DIR}"

echo "[$(date -u)] Starting Gitea container..."
docker compose -f "${GITEA_DIR}/docker-compose.yml" start gitea

rm -f "${LOCAL_ARCHIVE}"
echo "[$(date -u)] Restore completed successfully from ${BACKUP_KEY}!"
