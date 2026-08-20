#!/bin/bash

clear

echo "======================================"
echo "        NETWORK SCANNER"
echo "======================================"
echo

# Check whether nmap is installed
if ! command -v nmap >/dev/null 2>&1; then
    echo "[!] Nmap is not installed."
    echo "Install it with:"
    echo "sudo apt install nmap"
    exit 1
fi

# Target
read -rp "Enter target IP / range (example: 192.168.1.10 or 192.168.1.0/24): " TARGET

if [[ -z "$TARGET" ]]; then
    echo "[!] Target cannot be empty."
    exit 1
fi

# Ports
read -rp "Enter port(s) (example: 22,80,443 or 1-1000): " PORTS

if [[ -z "$PORTS" ]]; then
    echo "[!] Port cannot be empty."
    exit 1
fi

echo
echo "Select scan type:"
echo "--------------------------------------"
echo "1) TCP Connect Scan"
echo "2) UDP Scan"
echo "3) SYN Scan"
echo "--------------------------------------"

read -rp "Enter your choice [1-3]: " CHOICE

echo
echo "Target : $TARGET"
echo "Ports  : $PORTS"
echo

case "$CHOICE" in

    1)
        echo "[+] Starting TCP Connect Scan..."
        echo
        nmap -sT -p "$PORTS" "$TARGET"
        ;;

    2)
        echo "[+] Starting UDP Scan..."
        echo
        nmap -sU -p "$PORTS" "$TARGET"
        ;;

    3)
        echo "[+] Starting SYN Scan..."

        if [[ $EUID -ne 0 ]]; then
            echo "[!] SYN scan requires root privileges."
            echo "[!] Re-run using:"
            echo "    sudo ./network_scanner.sh"
            exit 1
        fi

        echo
        nmap -sS -p "$PORTS" "$TARGET"
        ;;

    *)
        echo "[!] Invalid choice."
        exit 1
        ;;
esac

echo
echo "======================================"
echo "           SCAN COMPLETE"
echo "======================================"