# Playbook L1 — SSH Bruteforce

## Objectif
Triage et containment initial d'une alerte SSH bruteforce.

## Étapes principales
1. Identification : timestamp, hôte cible, IP source.
2. Collecte : /var/log/auth.log, journalctl, pcap ciblé (tcpdump).
3. Enrichissement : whois, abuseipdb, nmap -sV.
4. Containment : iptables (block), isoler VM si besoin.
5. Remédiation : réinitialiser mots de passe, révoquer clés, vérifier persistence.
6. Escalade à L2/IR si compromission confirmée.

## Commandes utiles
sudo tail -n 200 /var/log/auth.log | egrep "sshd|Failed password|Accepted password"
sudo tcpdump -i eth1 host <ip_source> and port 22 -w ~/captures/ssh_suspect.pcap -c 500
sudo iptables -I INPUT -s <ip_source> -j DROP
