# Analyse Réseau - ${DATE}

## Objectif
Capturer et analyser le trafic réseau sur l'interface 'eth1' avec tcpdump & tshark.

## Étapes réalisées
1. Créer dossier de captures:
mkdir -p ~/captures

2. Capture courte (20 paquets):
sudo tcpdump -i eth1 -c 20 -w ~/captures/test_eth1.pcap

3. Résumé des conversations IP:
tshark -r ~/captures/test_eth1.pcap -q -z conv,ip

4. Voir les 20 premières trames:
tshark -r ~/captures/test_eth1.pcap -T fields -e frame.number -e _ws.col.Protocol -e ip.src -e ip.dst -e _ws.col.Info | sed -n '1,20p'

## Observations
- Exemples d'IPs vues : 192.168.56.11, 192.168.56.12, 192.168.56.13
- Traffic: ICMP echo request/reply + ARP.

## Note: stockage pcap
Les fichiers pcap peuvent être volumineux. Par défaut, ils sont placés dans ~/captures/ et ajoutés dans .gitignore pour ne pas polluer le repo.
