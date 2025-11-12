# Playbook L1 — Network check (SOC-LAB)

## Objectif
Vérifier la connectivité entre les VMs du SOC-lab.

## Étapes
1. Depuis Kali (192.168.56.20):
- ping -c 4 192.168.56.10 # ELK
- ping -c 4 192.168.56.11 # Wazuh
- ping -c 4 192.168.56.12 # Suricata
2. Vérifier IPs sur chaque VM: ip a
3. Scanner réseau: nmap -sn 192.168.56.0/24
4. Vérifier accès Internet: ping -c 4 8.8.8.8
