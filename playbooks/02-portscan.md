# Playbook L1 — Portscan détecté

## Objectif
Triage et réponse à la détection d'un scan de ports.

## Étapes principales
1. Identification : extraire timeframe et IP source (eve.json / logs).
2. Collecte : capture pcap ciblée, sauver preuves.
3. Enrichissement : whois, vérifier si scan autorisé.
4. Containment : iptables (block) ou actions hyperviseur.
5. Remédiation : monitorer, escalader si comportement persistant.

## Commandes utiles
tshark -r file.pcap -Y "tcp.flags.syn==1 && tcp.flags.ack==0"
sudo nmap -sS -p 1-65535 -T4 <ip_source> -oN ~/captures/nmap_full_<ip>.txt
sudo iptables -I INPUT -s <ip_source> -j DROP
