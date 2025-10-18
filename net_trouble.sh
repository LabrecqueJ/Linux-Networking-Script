#!/bin/bash

echo "Welcome to the network trooubleshooting script"
echo "are you using 1:Debain or 2:CentOS, please enter 1 or 2"
user_in="3"
read user_in
while [[ $user_in != "1" && $user_in != "2" ]];
do
	echo "$user_in is an invalid selection"
	read user_in
done
if [ $user_in == 1 ]; then
	version="Debian"
else
	version="CentOS"
fi

echo "You are using $version"
echo "Please select from the menu of common problems:"
echo "1: Slow Connection"
echo "2: No Connection"
echo "3: DNS Problems"
echo "4: Loopback Problems"
echo "5: LAN Problems"
echo "6: static IP Problems"
read user_in

while [[ $user_in != "1" && $user_in != "2" && $user_in != "3" && $user_in != "4" && $user_in != "5" && $user_in != "6" ]];
do
	echo "$user_in is an invalid selection"
	read user_in
done

if [ $user_in == "1" ]; 
then
	echo "Slow Connection Chosen"
	echo ""
	echo "If possible try using a wired connection or moving closer to the router"
	echo "If that doesn't work disconect unused devices and check network bandwith for more advanced solutions"
fi
if [ $user_in == "2" ];
then
	echo "No Connection Chosen"
	echo ""
	echo "Try restarting the router and if you have a wired connection check for damaged or loose cables "
	if [ $version == "Debian" ];
	then
		echo "Since your using Debian you can additionally check the Network Configuration files found at /etc/network/interfaces for issues"
	else
		echo "Since your using CentOS you can additionally check the Network Configuration files found at /etc/NetworkManager/system-connections/ for issues"
	fi
fi
if [ $user_in == "3" ];
then
	echo "DNS Problems Chosen"
	echo ""
	echo "Try rebooting the computer or connection, additionally since your using $version check /etc/resolv.conf for problems with your nameserver addressing"
fi
if [ $user_in == "4" ];
then
	echo "Loopback Problems Chosen"
	echo ""
	echo "Check firewall settings as well as ip route tables using ip r to ensure that the interface is listening on the correct address"
	echo "additionally check ip a in the lo interface to compare address found in route table"
fi
if [ $user_in == "5" ];
then
	echo "LAN Problems Chosen"
	echo "" 
	echo "Ensure that your IP address is inside the scope for your local network using ip a if that doesnt resolve it try allowing auto configuration for your address"
fi
if [ $user_in == "6" ]; 
then
	echo "Static IP Problems Chosen"
	echo ""
	echo "check subnet masks using ip a"
	if [ $version == "Debian" ];
	then
		echo "since your using Debian check the network configuration files in /etc/network/interfaces to esnure your configuration is using an address in the range of the dhcp"
	else
		echo "since your using CentOS check the network configuration files in /etc/NetworkManager/system-connections to ensure your configuration is using an address in the range of the dhcp"
	fi
fi
echo "Thank you for using the Networking Troubleshooting Script"
