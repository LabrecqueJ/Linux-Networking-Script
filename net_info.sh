#!/bin/bash

echo "IP Address"
ip address | grep -Eo 'inet ([0-9]{1,3}\.){3}[0-9]{1,3}/[0-9]{1,2}' | grep -v '127\.0\.0\.1'

echo ""
echo ""
echo "Network Configuration File"
cat /etc/NetworkManager/system-connections/enp0s3.nmconnection
echo ""
echo ""
echo "Existing Connections"
nmcli connection
echo ""
echo ""
echo "IP Route Table"
ip route
echo ""
echo ""
echo "Name Server"
cat /etc/resolv.conf
echo "IP Address" > net_resource.txt
ip address | grep -Eo 'inet ([0-9]{1,3}\.){3}[0-9]{1,3}/[0-9]{1,2}' | grep -v '127\.0\.0\.1' >> net_resource.txt
echo "" >> net_resouce.txt
echo "Network Configuration" >> net_resource.txt
echo "" >> net_resource.txt
cat /etc/NetworkManager/system-connections/enp0s3.nmconnection >> net_resource.txt
echo "" >> net_resource.txt
echo "Existing Connections" >> net_resource.txt
nmcli connection >> net_resource.txt
echo "" >> net_resource.txt
echo "IP Route Table" >> net_resource.txt
ip route >> net_resource.txt
echo "" >> net_resource.txt
echo "Name Server" >> net_resource.txt
cat /etc/resolv.conf >> net_resource.txt

