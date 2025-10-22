#!/bin/bash
# Restore script for WordPress database

if [ -z "$1" ]; then
    echo "Usage: ./restore.sh <backup-file.sql.gz>"
    echo ""
    echo "Available backups:"
    ls -lh ./backups/*.sql.gz 2>/dev/null || echo "No backups found"
    exit 1
fi

BACKUP_FILE="$1"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found: $BACKUP_FILE"
    exit 1
fi

echo "╔════════════════════════════════════════╗"
echo "║   ASCII ART SHOP - RESTORE            ║"
echo "╔════════════════════════════════════════╗"
echo ""
echo "⚠️  This will overwrite the current database!"
echo ""
read -p "Continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Restore cancelled."
    exit 0
fi

echo ""
echo "📦 Restoring database from: $BACKUP_FILE"

# Decompress if needed
if [[ "$BACKUP_FILE" == *.gz ]]; then
    gunzip -c "$BACKUP_FILE" | docker-compose exec -T db mysql \
        -u${MYSQL_USER:-wpuser} \
        -p${MYSQL_PASSWORD:-wppassword123} \
        ${MYSQL_DATABASE:-wordpress}
else
    docker-compose exec -T db mysql \
        -u${MYSQL_USER:-wpuser} \
        -p${MYSQL_PASSWORD:-wppassword123} \
        ${MYSQL_DATABASE:-wordpress} \
        < "$BACKUP_FILE"
fi

if [ $? -eq 0 ]; then
    echo "✓ Database restored successfully!"
    echo ""
    echo "Flushing WordPress cache..."
    docker-compose exec wpcli wp cache flush --allow-root 2>/dev/null
    echo ""
    echo "╔════════════════════════════════════════╗"
    echo "Restore complete!"
    echo "╔════════════════════════════════════════╗"
else
    echo "✗ Database restore failed!"
    exit 1
fi

