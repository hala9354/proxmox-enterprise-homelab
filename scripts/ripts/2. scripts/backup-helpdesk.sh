#!/bin/bash
# ==============================================================================
# Skript: backup-helpdesk.sh
# Beschreibung: Automatisches Backup der IT-Helpdesk SQLite-Datenbank
# ==============================================================================

SOURCE_DB="/opt/it-helpdesk/helpdesk.db"
BACKUP_DIR="/mnt/backup/helpdesk"
DATUM=$(date +"%Y-%m-%d_%H-%M")
BACKUP_FILE="$BACKUP_DIR/helpdesk_backup_$DATUM.tar.gz"

# Backup-Verzeichnis erstellen, falls nicht vorhanden
mkdir -p "$BACKUP_DIR"

# Prüfen, ob die Datenbank existiert
if [ -f "$SOURCE_DB" ]; then
    tar -czf "$BACKUP_FILE" "$SOURCE_DB"
    echo "[OK] Backup erfolgreich erstellt: $BACKUP_FILE"
    
    # Alte Backups löschen (älter als 7 Tage)
    find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -delete
    echo "[INFO] Backups älter als 7 Tage wurden bereinigt."
else
    echo "[FEHLER] Datenbank unter $SOURCE_DB nicht gefunden!"
    exit 1
fi
