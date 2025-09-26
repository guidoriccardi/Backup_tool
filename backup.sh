#!/bin/bash

# === CONFIGURAZIONE DI BASE ===
DEFAULT_USER_HOME="/home/$USER"                       # Default: directory home da salvare
DEFAULT_DEST_DIR="$DEFAULT_USER_HOME/Backup"         # Default: cartella di destinazione
DEFAULT_EXCLUDE_DIR="Backup"                         # Default: cartella da escludere
DATE=$(date +"%Y-%m-%d_%H-%M-%S")                     # Timestamp
BACKUP_NAME="home_backup_$DATE.tar.gz"               # Nome file di backup

# === INPUT UTENTE ===
read -p "Inserisci la directory da salvare ( premi solo invio per default: $DEFAULT_USER_HOME): " USER_HOME
USER_HOME="${USER_HOME:-$DEFAULT_USER_HOME}"

read -p "Inserisci la cartella di destinazione del backup ( premi solo invio per default: $DEFAULT_DEST_DIR): " DEST_DIR
DEST_DIR="${DEST_DIR:-$DEFAULT_DEST_DIR}"

read -p "Inserisci la cartella da escludere (premi solo invio per default: $DEFAULT_EXCLUDE_DIR): " EXCLUDE_DIR
EXCLUDE_DIR="${EXCLUDE_DIR:-$DEFAULT_EXCLUDE_DIR}"

FULL_PATH="$DEST_DIR/$BACKUP_NAME"

# === CONTROLLO pigz ===
if ! command -v pigz &> /dev/null; then
    echo "pigz non è installato. Installalo con: sudo apt install pigz"
    exit 1
fi

# === CREAZIONE DESTINAZIONE ===
if [ ! -d "$DEST_DIR" ]; then
    echo "🔍 Creo la cartella di destinazione: $DEST_DIR"
    mkdir -p "$DEST_DIR" || { echo "Errore nella creazione della cartella"; exit 1; }
fi

# === ESECUZIONE BACKUP CON pigz ===
echo "Backup della home ($USER_HOME)..."
echo "Escludendo: $EXCLUDE_DIR"
echo "Salvando in: $FULL_PATH"

tar --exclude="$EXCLUDE_DIR" -I pigz -cf "$FULL_PATH" -C "$USER_HOME" .

# === VERIFICA ===
if [ $? -eq 0 ]; then
    echo "Backup completato con successo!"
    echo "File salvato in: $FULL_PATH"
else
    echo "Errore durante il backup!"
fi
