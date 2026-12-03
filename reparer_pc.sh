#!/bin/bash
clear
echo "=== NETTOYAGE ET REPARATION DU SYSTEME ==="
sudo dpkg --configure -a
sudo apt-get install -f -y
sudo apt-get autoremove -y
sudo apt-get autoclean
flatpak uninstall --unused -y 2>/dev/null
setxkbmap fr latin9
setxkbmap -option
notify-send "Maintenance Terminée" "Votre ordinateur a été nettoyé et vérifié."
read -p "Opération terminée ! Appuyez sur Entrée..."
