# Playbook L1 — SSH Bruteforce

## But
Triage et containment initial d'une alerte SSH bruteforce.

## Étapes
1. Identifier l'alerte dans Kibana
2. Récupérer logs: /var/log/auth.log
3. Enrichissement: whois, virustotal
4. Containment: iptables -I INPUT -s <src_ip> -j DROP
5. Escalation: notifier SOC lead
