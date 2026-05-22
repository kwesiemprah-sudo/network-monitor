#!/usr/bin/env bash


# This script displays all active network protocol activity on this machine.
# It uses ss, ip, and cat to gather TCP, UDP, DNS, and routing information.

# Print the date and time the scan was run
echo "Network Protocol Scan"
echo "Run time: $(date)"
echo ""

# ---------------------------------------------------------------
# TCP CONNECTIONS
# ss -t shows all active TCP connections
# -a includes connections that are idle or waiting
# awk skips the header row and prints the status, local and remote address
# ---------------------------------------------------------------
echo "TCP CONNECTIONS"
echo "---------------"
ss -t -a | awk 'NR>1 {print $1, $4, $5}'
echo ""


# ---------------------------------------------------------------
# UDP CONNECTIONS
# Same as TCP but -u filters for UDP protocol instead
# UDP is used for faster, connectionless communication like DNS and video
# ---------------------------------------------------------------
echo "UDP CONNECTIONS"
echo "---------------"
ss -u -a | awk 'NR>1 {print $1, $4, $5}'
echo ""


# ---------------------------------------------------------------
# LISTENING PORTS
# -l shows only ports that are open and waiting for incoming connections
# -n shows port numbers instead of service names
# ---------------------------------------------------------------
echo "LISTENING PORTS"
echo "---------------"
ss -l -n | awk 'NR>1 {print $1, $4}'
echo ""


# ---------------------------------------------------------------
# ACTIVE CONNECTIONS AND THE PROCESS USING THEM
# -p adds the name of the program responsible for each connection
# This helps identify which application is using the network
# ---------------------------------------------------------------
echo "ACTIVE CONNECTIONS AND PROCESSES"
echo "---------------------------------"
ss -t -p | awk 'NR>1 {print $1, $4, $5}'
echo ""


# ---------------------------------------------------------------
# DNS SERVERS
# /etc/resolv.conf is a system file that stores DNS server addresses
# grep filters the file to show only lines with the word nameserver
# DNS translates domain names like google.com into IP addresses
# ---------------------------------------------------------------
echo "DNS SERVERS"
echo "-----------"
cat /etc/resolv.conf | grep "nameserver"
echo ""


# ---------------------------------------------------------------
# ROUTING TABLE
# ip route shows how the machine decides where to send network traffic
# It acts like a map for outgoing data packets
# ---------------------------------------------------------------
echo "ROUTING TABLE"
echo "-------------"
ip route
echo ""


# ---------------------------------------------------------------
# NETWORK INTERFACES
# ip -brief addr shows all network cards and their assigned IP addresses
# This includes ethernet, WiFi, and the loopback interface
# ---------------------------------------------------------------
echo "NETWORK INTERFACES"
echo "------------------"
ip -brief addr
echo ""


echo "Scan complete."
