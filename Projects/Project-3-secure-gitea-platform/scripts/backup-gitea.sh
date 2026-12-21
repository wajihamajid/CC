#!/usr/bin/env bash
set -euo pipefail

BACKUP_BUCKET="${BACKUP_BUCKET:-project3-gitea-dev-backups-0ae20837}"
AWS_REGION="${AWS_REGION:-ap-southeast-2}"
GITEA_DIR="/opt/gitea"
TMP_DIR="/tmp/gitea-backups"
TIMESTAMP="$(date -u +%Y%m%dT%H%M%SZ)"
ARCHIVE_NAME="gitea-backup-${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${TMP_DIR}/${ARCHIVE_NAME}"

mkdir -p "${TMP_DIR}"

echo "[$(date -u)] Stopping Gitea container for consistent backup..."
docker compose -f "${GITEA_DIR}/docker-compose.yml" stop gitea

echo "[$(date -u)] Creating compressed backup archive ${ARCHIVE_NAME}..."
tar -czf "${ARCHIVE_PATH}" -C "${GITEA_DIR}" data

echo "[$(date -u)] Restarting Gitea container..."
docker compose -f "${GITEA_DIR}/docker-compose.yml" start gitea

echo "[$(date -u)] Uploading ${ARCHIVE_NAME} to s3://${BACKUP_BUCKET}/backups/..."
aws s3 cp "${ARCHIVE_PATH}" "s3://${BACKUP_BUCKET}/backups/${ARCHIVE_NAME}" --region "${AWS_REGION}"

echo "[$(date -u)] Cleaning up local temporary archive..."
rm -f "${ARCHIVE_PATH}"

echo "[$(date -u)] Backup completed successfully: s3://${BACKUP_BUCKET}/backups/${ARCHIVE_NAME}"
