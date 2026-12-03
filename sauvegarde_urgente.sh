#!/bin/bash
clear
echo "=== SAUVEGARDE DE VOS FICHIERS IMPORTANTS ==="
DEST=$(ls -d /media/$USER/* 2>/dev/null | head -n 1)
if [ -z "$DEST" ]; then
    echo "ERREUR : Aucun disque dur externe détecté !"
else
    DOSSIER_SAUV="$DEST/Sauvegarde_Portege_$(date +%Y-%m-%d)"
    mkdir -p "$DOSSIER_SAUV"
    cp -rv ~/Bureau/*.7z ~/Documents ~/Images ~/tri_videos.sh "$DOSSIER_SAUV/" 2>/dev/null
    notify-send "Sauvegarde Réussie" "Vos fichiers sont en sécurité sur le disque externe."
fi
read -p "Appuyez sur Entrée pour fermer..."
