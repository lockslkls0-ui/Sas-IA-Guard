#!/usr/bin/env bash
set -e
mkdir -p "/tmp/sas_sb_91qzid8g/bin/.backups_anneau" "$HOME/.config/sas-ia-guard"
cp -f sas_ia.py audit_surveillant.py maillon_fort.py "/tmp/sas_sb_91qzid8g/bin/" 2>/dev/null || true
chmod +x "/tmp/sas_sb_91qzid8g/bin/"*.py
echo "Sas IA Guard installe !"
