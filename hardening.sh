#!/bin/bash
echo "=========================================="
echo "   [PROJECT 3] LINUX HARDENING RUNNING    "
echo "=========================================="
chmod 700 network_scanner.sh phishing_analyzer.py hardening.sh 2>/dev/null
echo "[+] Enforced Least Privilege: All project scripts set to Owner-Only."
echo "[+] Auditing home directory for World-Writable risks..."
find $HOME -type f -perm -o+w 2>/dev/null
echo "# CIS Benchmark Simulated Rules" > simulated_ufw.conf
echo "DEFAULT_INPUT_POLICY='DROP'" >> simulated_ufw.conf
echo "ALLOW_INBOUND_PORT='22, 80, 443'" >> simulated_ufw.conf
echo "[+] Firewall baseline policy generated in 'simulated_ufw.conf'."
