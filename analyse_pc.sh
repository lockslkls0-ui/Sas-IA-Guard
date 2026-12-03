#!/bin/bash
clear
echo "=================================================="
echo "   DIAGNOSTIC COMPLET DU TOSHIBA PORTEGE R830"
echo "=================================================="
echo -e "\n[1] TEMPERATURE DU PROCESSEUR :"
sensors | grep -E "Core|temp1" || inxi -s
echo -e "\n[2] ETAT DE SANTE DU DISQUE DUR INTERNE (/dev/sda) :"
sudo smartctl -H /dev/sda 2>/dev/null || echo "Installez smartmontools pour le test SMART."
echo -e "\n[3] ERREURS DISQUE RECENTES :"
sudo dmesg -T | grep -i "I/O error" | tail -n 5 || echo "Aucune nouvelle erreur disque."
echo -e "\n[4] ESPACE DISQUE DISPONIBLE :"
df -h / /media/$USER/* 2>/dev/null
echo -e "\n=================================================="
read -p "Appuyez sur Entrée pour fermer..."
