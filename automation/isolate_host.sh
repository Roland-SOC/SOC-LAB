#!/bin/bash
# Usage: ./isolate_host.sh <IP>
IP="$1"
[ -z "$IP" ] && { echo "Usage: $0 <IP>"; exit 1; }
sudo iptables -I INPUT -s "$IP" -j DROP
echo "Host $IP isolated."
