# 🛡️ Sas IA Guard (v5 Universel)

Bouclier d'exécution sécurisée pour commandes générées par IA sous Linux.

## Fonctionnement
1. **Analyse syntaxique à blanc** (Python, Bash, détection d'URLs coupées ou de balises non fermées).
2. **Détection universelle** de n'importe quel dossier ciblé sur le système (`~/...`, `$HOME/...`, `/...`).
3. **Clonage en bac à sable (`/tmp`)** et exécution à blanc avant toute modification réelle.
4. **Audits automatiques & Snapshot Git** avant application sur le dossier réel.

## Installation rapide (Linux)
```bash
bash install.sh
```
