#!/bin/bash
echo "=========================================="
echo "   [PROJECT 1] NETWORK SCANNER RUNNING    "
echo "=========================================="
TARGET="127.0.0.1"
echo "[+] Scanning $TARGET using Nmap..."
nmap -sV -F $TARGET > scan_report.txt 2>/dev/null
grep "open" scan_report.txt > open_ports.txt
if [ -s open_ports.txt ]; then
    cat open_ports.txt
else
    echo "[+] No open ports found on local interface."
fi
