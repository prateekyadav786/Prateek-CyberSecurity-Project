#!/bin/bash
clear
echo "=========================================================="
echo "    PRATEEK YADAV - CYBERSECURITY MAIN CONTROL PANEL     "
echo "=========================================================="
echo "1. Run Project 1: Network Vulnerability Assessment (.sh)"
echo "2. Run Project 2: Phishing & MITRE ATT&CK Mapping (.py)"
echo "3. Run Project 3: Linux System Hardening Audit (.sh)"
echo "4. Exit"
echo "=========================================================="
read -p "Aap kaun sa project chalana chahte hain? [1-4]: " choice

case $choice in
    1)
        bash network_scanner.sh
        ;;
    2)
        python3 phishing_analyzer.py
        ;;
    3)
        bash hardening.sh
        ;;
    4)
        echo "Exiting Control Panel. Stay Secure!"
        exit 0
        ;;
    *)
        echo "[!] Invalid input. Dubara run karein."
        ;;
esac
