#!/bin/bash
# Usage: ./automation/isolate_host.sh <IP>
IP="\$1"
if [ -z "\$IP" ]; then
echo "Usage: \$0 <IP>"
exit 1
fi
sudo iptables -I INPUT -s "\$IP" -j DROP
echo "Host \$IP isolated (iptables)."
