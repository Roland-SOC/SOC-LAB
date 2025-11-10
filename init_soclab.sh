#!/usr/bin/env bash
set -e

# init_soclab.sh
# Script de création de la structure initiale SOC-lab pour l'utilisateur GitHub Roland-SOC

AUTHOR="Roland-SOC"
EMAIL="ton.email@example.com" # -> modifie si tu veux
REPO_REMOTE_SSH="git@github.com:Roland-Soc/SOC-lab.git"
REPO_REMOTE_HTTPS="https://github.com/Roland-SOC/SOC-lab.git"

echo "[*] Création de la structure SOC-lab ..."
mkdir -p docs diagrams configs/suricata configs/filebeat configs/wazuh playbooks hunting/elastic_queries hunting/sigma_rules dashboards/kibana dashboards/screenshots tryhackme reports automation tools parsers

echo "[*] Création de .gitignore ..."
cat > .gitignore <<'EOF'
# OS / Editor
.DS_Store
Thumbs.db
.vscode/
.idea/

# Keys / Secrets
*.key
*.pem
secrets.yml
.env

# Logs / runtime
*.log
/var/log/
EOF

echo "[*] Création LICENSE (MIT placeholder) ..."
cat > LICENSE <<'EOF'
MIT License

Copyright (c) $(date +"%Y") Roland-Soc

Permission is hereby granted, free of charge, to any person obtaining a copy...
(Replace this block with the full MIT text if publishing)
EOF

echo "[*] Création README.md ..."
cat > README.md <<EOF
# 🛡️ SOC-lab - Mon laboratoire personnel

## Objectif
Laboratoire personnel pour pratiquer la défense (Suricata, Wazuh, ELK) et centraliser les notes TryHackMe.

## Quickstart (résumé)
1. Cloner le repo (ou créer localement et ajouter remote)
2. Lire docs/architecture.md
3. Voir configs/*/*.example pour les configs
4. Ne jamais commit d'informations sensibles

## Structure
- configs/: fichiers de configuration (exemples)
- playbooks/: procédures d'investigation L1
- hunting/: queries Elastic / Sigma rules
- dashboards/: exports Kibana
- tryhackme/: writeups et notes

## Auteur
Roland-SOC - Contact: ${rolandhouga4@gmail.com}
EOF

echo "[*] Création SECURITY.md & CONTRIBUTING.md ..."
cat > SECURITY.md <<'EOF'
# SECURITY POLICY
Pour rapporter une vulnérabilité ou IoC sensible, contacte [ton-email@exemple.com].
Ne publiez pas ici de données sensibles ou clés privées.
EOF

cat > CONTRIBUTING.md <<'EOF'
# Contributing
- Branches: feature/<nom>, dev -> main
- Commit messages clairs
- Pas d'informations sensibles dans les commits
EOF

echo "[*] Création docs/architecture.md ..."
cat > docs/architecture.md <<'EOF'
# Architecture recommandée (exemple)
- vm-soc (Elasticsearch + Kibana + Filebeat)
- vm-wazuh (Wazuh manager + API)
- vm-suricata (Suricata sensor)
- vm-kali (machine offensive / tests)
Host-only network: 192.168.56.0/24
EOF

echo "[*] Création playbooks exemples ..."
cat > playbooks/01-ssh-bruteforce.md <<'EOF'
# Playbook L1 — SSH Bruteforce

## But
Triage et containment initial d'une alerte SSH bruteforce.

## Étapes
1. Identifier l'alerte dans Kibana
2. Récupérer logs: /var/log/auth.log
3. Enrichissement: whois, virustotal
4. Containment: iptables -I INPUT -s <src_ip> -j DROP
5. Escalation: notifier SOC lead
EOF

cat > playbooks/02-portscan.md <<'EOF'
# Playbook L1 — Portscan

## But
Triage d'un scan de ports détecté par Suricata.

## Étapes
1. Identifier source/destination dans alert
2. Vérifier si scan provenait d'un scanner interne/autorisé
3. Si malveillant: bloquer IP, ajouter règle IDS
EOF

echo "[*] Création template TryHackMe ..."
cat > tryhackme/intro-to-cyber.md <<'EOF'
# Intro to Cyber Security – TryHackMe
**Date:** YYYY-MM-DD
**Room:** Intro to Cyber Security

## Concepts clés
- CIA triad
- Types d'attaques

## Liens avec mon SOC
- IDS -> Suricata
- SIEM -> Wazuh + ELK
EOF

echo "[*] Création hunting query example ..."
cat > hunting/elastic_queries/suspicious_ssh_login.json <<'EOF'
{
"query": {
"bool": {
"must": [
{ "match": { "event.module": "ssh" } },
{ "range": { "@timestamp": { "gte": "now-1d" } } }
]
}
}
}
EOF

echo "[*] Création placeholders dashboards/reports/automation ..."
echo "{}" > dashboards/kibana/suricata-dashboard.json

cat > reports/red_blue_exercise_YYYYMMDD.md <<'EOF'
# Red vs Blue Exercise - YYYY-MM-DD
Résumé de l'exercice, timeline, IoC, leçons apprises.
EOF

cat > automation/isolate_host.sh <<'EOF'
#!/bin/bash
# Usage: ./isolate_host.sh <IP>
IP="$1"
if [ -z "$IP" ]; then echo "Usage: $0 <IP>"; exit 1; fi
sudo iptables -I INPUT -s $IP -j DROP
echo "Host $IP isolated (iptables)."
EOF
chmod +x automation/isolate_host.sh

echo "[*] Git initial commit ..."
git add .
git commit -m "Init SOC-lab structure + templates (Roland-Soc)" || true

# Try to push if remote set
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
REMOTE_URL=$(git config --get remote.origin.url || true)
if [ -n "$REMOTE_URL" ]; then
echo "[*] Remote exists: $REMOTE_URL -> attempt push"
git push origin main || echo "[!] Push failed - verify remote/auth"
else
echo "[!] Aucun remote défini. Après création du repo sur GitHub, exécute :"
echo " git remote add origin $REPO_REMOTE_SSH"
echo " git push -u origin main"
fi
else
echo "[!] Vous n'êtes pas dans un repo git. Initialise localement puis relance le script."
fi

echo "[*] Fini. Vérifie les fichiers puis modifie EMAIL dans le script si besoin."
