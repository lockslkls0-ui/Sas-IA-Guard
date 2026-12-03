#!/usr/bin/env bash
set -e
mkdir -p "/tmp/sas_sb_wjg310ef/bin/.backups_anneau" "$HOME/.config/sas-ia-guard"
cp -f sas_ia.py audit_surveillant.py maillon_fort.py "/tmp/sas_sb_wjg310ef/bin/" 2>/dev/null || true
chmod +x "/tmp/sas_sb_wjg310ef/bin/"*.py
cp -f "/tmp/sas_sb_wjg310ef/bin/"*.py "/tmp/sas_sb_wjg310ef/bin/.backups_anneau/"
echo "✅ Sas IA Guard installé dans /tmp/sas_sb_wjg310ef/bin !"
