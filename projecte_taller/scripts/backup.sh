#!/bin/bash
# script backup de la base de dades
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup_taller_$DATE.sql"

mkdir -p "$BACKUP_DIR"

echo "Fent backup de la base de dades..."
docker exec db sh -c 'exec mysqldump taller -uroot -pexample' > "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "Backup guardat a: $BACKUP_FILE"
else
    echo "ERROR: No s'ha pogut fer el backup"
    exit 1
fi

# Eliminar backups de més de 7 dies (recomanat)
find "$BACKUP_DIR" -name "backup_*.sql" -mtime +7 -delete
echo "Backups antics eliminats."
