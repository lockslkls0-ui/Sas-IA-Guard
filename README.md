# 🛡️ Sas IA Guard (AI Sandbox Guard)

Bouclier d'exécution sécurisée pour commandes générées par IA sous Linux.

## Fonctionnement
1. **Analyse syntaxique à blanc** (Python, Bash, détection d'URLs coupées ou d'amputations de code).
2. **Clonage en bac à sable (`/tmp`)** des dossiers ciblés avant toute modification réelle.
3. **Exécution & Audits automatiques** dans `/tmp` avec vérification d'intégrité des fichiers.
4. **Snapshot Git automatique** avant application sur le dossier réel.
