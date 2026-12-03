# Sas IA Guard (v5 Universel)

Bouclier d'execution securisee pour commandes generees par IA sous Linux.

## Fonctionnement
1. Analyse syntaxique a blanc (Python, Bash, detection d'URLs coupees).
2. Detection universelle de n'importe quel dossier cible sur le systeme.
3. Clonage en bac a sable (/tmp) et execution a blanc avant modification reelle.
4. Audits automatiques et Snapshot Git avant application.

## Installation rapide (Linux)
    bash install.sh
