# Playbook L1 — Portscan

## But
Triage d'un scan de ports détecté par Suricata.

## Étapes
1. Identifier source/destination dans alert
2. Vérifier si scan provenait d'un scanner interne/autorisé
3. Si malveillant: bloquer IP, ajouter règle IDS
