#!/usr/bin/env bash
set -e

# init_soclab.sh (version corrigée)
AUTHOR="Roland-SOC"
EMAIL="ton.email@example.com"
EOF

echo "[*] Création SECURITY.md & CONTRIBUTING.md ..."
cat > SECURITY.md <<'EOF'
# SECURITY POLICY
Pour rapporter une vulnérabilité ou IoC sensible, contacte [ton-email@exemple.com].
EOF

cat > CONTRIBUTING.md <<'EOF'
# Contributing
- Branches: feature/<nom>, dev -> main
- Commit messages clairs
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
EOF

cat > playbooks/02-portscan.md <<'EOF'
# Playbook L1 — Portscan
## But
Triage d'un scan de ports détecté par Suricata.
EOF

echo "[*] Création template TryHackMe ..."
cat > tryhackme/intro-to-cyber.md <<'EOF'
# Intro to Cyber Security – TryHackMe
**Date:** YYYY-MM-DD
**Room:** Intro to Cyber Security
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

# configure local git identity only if not set globally
if ! git config user.name >/dev/null; then
git config user.name "Roland-SOC"
fi
if ! git config user.email >/dev/null; then
git config user.email "${EMAIL}"
fi

git add .
git commit -m "Init SOC-lab structure + templates (Roland-SOC)" || true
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
