#!/bin/bash
# Backup script for WordPress database and uploads

BACKUP_DIR="./backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="wpshop_backup_${TIMESTAMP}.sql"

echo "╔════════════════════════════════════════╗"
echo "║   ASCII ART SHOP - BACKUP             ║"
echo "╔════════════════════════════════════════╗"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Backup database
echo "📦 Backing up database..."
docker-compose exec -T db mysqldump \
    -u${MYSQL_USER:-wpuser} \
    -p${MYSQL_PASSWORD:-wppassword123} \
    ${MYSQL_DATABASE:-wordpress} \
    > "${BACKUP_DIR}/${BACKUP_FILE}"

if [ $? -eq 0 ]; then
    echo "✓ Database backed up to: ${BACKUP_DIR}/${BACKUP_FILE}"
    
    # Compress backup
    gzip "${BACKUP_DIR}/${BACKUP_FILE}"
    echo "✓ Backup compressed to: ${BACKUP_DIR}/${BACKUP_FILE}.gz"
else
    echo "✗ Database backup failed!"
    exit 1
fi

# Calculate size
BACKUP_SIZE=$(du -h "${BACKUP_DIR}/${BACKUP_FILE}.gz" | cut -f1)
echo ""
echo "╔════════════════════════════════════════╗"
echo "Backup complete!"
echo "File: ${BACKUP_FILE}.gz"
echo "Size: ${BACKUP_SIZE}"
echo "╔════════════════════════════════════════╗"

