# Network setup - SOC-LAB (exemples)

VirtualBox:
- Adapter 1: NAT (Internet)
- Adapter 2: Internal Network -> soc-lab-net

Exemples Netplan (Ubuntu) - remplacer 'enp0s8' par ton interface:
ELK (192.168.56.10)
network:
version: 2
ethernets:
enp0s8:
dhcp4: no
addresses:
- 192.168.56.10/24

Kali (si pas netplan) - /etc/network/interfaces:
auto eth1
iface eth1 inet static
address 192.168.56.20
netmask 255.255.255.0
