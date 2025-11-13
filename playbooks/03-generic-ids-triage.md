# Playbook L1 — Triage d'une alerte IDS (template)

## But
Procédure pour triage initial d'alertes issues d'un IDS/SIEM (Suricata, Zeek, Wazuh).

## Checklist L1
- Identifier règle/alert & timeframe
- Récupérer logs (eve.json), pcap, processus
- Extraire IOCs (src_ip, dest_ip, domains)
- Containment temporaire (iptables)
- Escalader si compromission suspectée

## Commandes utiles
sudo jq -r 'select(.alert) | .timestamp, .src_ip, .dest_ip, .alert.signature' /var/log/suricata/eve.json
sudo tcpdump -i eth1 host <ip_src> -w ~/captures/alert_<ip>.pcap -c 10000
ps aux --sort=-%mem | head -n 30
