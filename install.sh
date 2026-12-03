#!/usr/bin/env bash
set -e
mkdir -p "$HOME/.local/bin/.backups_anneau" "$HOME/.config/sas-ia-guard"
cp -f sas_ia.py audit_surveillant.py maillon_fort.py "$HOME/.local/bin/" 2>/dev/null || true
chmod +x "$HOME/.local/bin/"*.py
cp -f "$HOME/.local/bin/"*.py "$HOME/.local/bin/.backups_anneau/"
echo "✅ Sas IA Guard installé dans ~/.local/bin !"
