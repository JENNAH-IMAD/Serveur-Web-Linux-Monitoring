#!/bin/bash

# === Script de sauvegarde automatique (Imad) ===

# Dossier source à sauvegarder
SOURCE="/var/www/html"

# Dossier destination
DEST="/home/$USER/backups"

# Date formatée
DATE=$(date +"%Y-%m-%d-%H-%M-%S")

# Nom de l'archive finale
FILE="$DEST/backup-$DATE.tar.gz"

# Créer destination si elle n'existe pas
mkdir -p "$DEST"

# Exécuter la sauvegarde
tar -czvf "$FILE" "$SOURCE"

# Résultat
echo "Sauvegarde terminée ! Fichier créé : $FILE"

