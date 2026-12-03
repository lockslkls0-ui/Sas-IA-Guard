#!/bin/bash
clear
SOURCE="/media/$USER/INTENS1"
DEST="$SOURCE/FICHIERS_TRIES"

mkdir -p "$DEST/Videos/Films_Series" "$DEST/Videos/Perso_Telephone" "$DEST/Videos/Web_Prive" "$DEST/Musiques" "$DEST/Telechargements_Archives"

echo "=================================================="
echo "   TRI AUTOMATIQUE DE VOS FICHIERS RECUPERES"
echo "=================================================="

find "$SOURCE" -maxdepth 2 -type d -name "recup_dir.*" | while read -r dossier; do
    find "$dossier" -type f | while read -r fichier; do
        ext="${fichier##*.}"
        ext_min=$(echo "$ext" | tr '[:upper:]' '[:lower:]')
        nom=$(basename "$fichier")

        case "$ext_min" in
            mp4|mkv|avi|mov|flv|wmv|webm)
                duree_ms=$(mediainfo --Inform="Video;%Duration%" "$fichier" 2>/dev/null)
                item_duree=$(( ${duree_ms:-0} / 60000 ))
                encodeur=$(mediainfo --Inform="General;%Encoded_Application%%Model%" "$fichier" 2>/dev/null)
                if [ "$item_duree" -ge 25 ]; then
                    mv -n "$fichier" "$DEST/Videos/Films_Series/$nom"
                    echo "🎬 Film/Série : $nom"
                elif [[ "$encodeur" =~ (Android|iOS|Apple|SM-|iPhone|Pixel) ]]; then
                    mv -n "$fichier" "$DEST/Videos/Perso_Telephone/$nom"
                    echo "📱 Vidéo Perso : $nom"
                else
                    mv -n "$fichier" "$DEST/Videos/Web_Prive/$nom"
                    echo "🔒 Vidéo Web : $nom"
                fi
                ;;
            mp3|flac|wav|m4a|ogg|wma|aac)
                mv -n "$fichier" "$DEST/Musiques/$nom"
                echo "🎵 Musique : $nom"
                ;;
            7z|zip|rar|tar|gz|iso|deb|exe|pdf)
                mv -n "$fichier" "$DEST/Telechargements_Archives/$nom"
                echo "📦 Archive/Téléchargement : $nom"
                ;;
        esac
    done
done

notify-send "Tri Terminé !" "Vos films, musiques et téléchargements sont rangés dans FICHIERS_TRIES."
paplay /usr/share/sounds/mint/stereo/dialog-information.ogg >/dev/null 2>&1 &
echo "=================================================="
read -p "Tri terminé ! Appuyez sur Entrée pour fermer..."
