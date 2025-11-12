# Récapitulatif - Configuration réseau SOC-LAB
Date : $(date +%F)
Auteur : Roland-SOC

## Plan d'adressage utilisé
- ELK (Elasticsearch + Kibana) : 192.168.56.10
- Wazuh (Wazuh manager) : 192.168.56.11
- Suricata (IDS sensor) : 192.168.56.12
- Kali (analyste) : 192.168.56.20

## Actions réalisées aujourd'hui
- VirtualBox: Adapter1 NAT, Adapter2 Internal Network "soc-lab-net"
- Configuration Netplan / /etc/network/interfaces pour chaque VM
- Tests: ping entre VMs + vérification NAT (dhclient eth0 si nécessaire)

## Prochaines étapes
- Installer Suricata / ELK / Wazuh et connecter les logs
- Créer dashboards Kibana et playbooks L1
