#!/bin/bash
# =========================================
# Script 1: Smart System Identity Report
# Author: Garima Singh
# Course: Open Source Software
# =========================================

#!/bin/bash
# =========================================
# Script 1: Smart System Identity Report
# =========================================

echo "========================================"
echo "   Open Source Audit — System Report"
echo "========================================"

USER_NAME=$(whoami)
HOME_DIR=$HOME
HOST_NAME=$(hostname)

KERNEL=$(uname -r)
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2)
UPTIME=$(uptime -p)
CURRENT_TIME=$(date)

CPU=$(lscpu | grep "Model name" | cut -d ':' -f2 | xargs)
RAM=$(free -h | awk '/Mem:/ {print $2}')
DISK=$(df -h / | awk 'NR==2 {print $4 " free out of " $2}')

echo "User           : $USER_NAME"
echo "Home Directory : $HOME_DIR"
echo "Host Name      : $HOST_NAME"
echo "----------------------------------------"
echo "OS             : $DISTRO"
echo "Kernel Version : $KERNEL"
echo "Uptime         : $UPTIME"
echo "Current Time   : $CURRENT_TIME"
echo "----------------------------------------"
echo "CPU            : $CPU"
echo "Total RAM      : $RAM"
echo "Disk Status    : $DISK"
echo "----------------------------------------"

echo "This system uses open-source software"
echo "License: GNU General Public License (GPL)"

echo "========================================"
echo "Report Generated Successfully"
echo "========================================"echo "========================================"
echo "   Open Source Audit — System Report"
echo "========================================"

# --- Variables ---
USER_NAME=$(whoami)
HOME_DIR=$HOME
HOST_NAME=$(hostname)

# --- System Info ---
KERNEL=$(uname -r)
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2)
UPTIME=$(uptime -p)
CURRENT_TIME=$(date)

# --- Hardware Info (Unique Addition) ---
CPU=$(lscpu | grep "Model name" | cut -d ':' -f2 | xargs)
RAM=$(free -h | awk '/Mem:/ {print $2}')

# --- Disk Info (Extra Feature) ---
DISK=$(df -h / | awk 'NR==2 {print $4 " free out of " $2}')

# --- Output ---
echo "User           : $USER_NAME"
echo "Home Directory : $HOME_DIR"
echo "Host Name      : $HOST_NAME"
echo "----------------------------------------"
echo "OS             : $DISTRO"
echo "Kernel Version : $KERNEL"
echo "Uptime         : $UPTIME"
echo "Current Time   : $CURRENT_TIME"
echo "----------------------------------------"
echo "CPU            : $CPU"
echo "Total RAM      : $RAM"
echo "Disk Status    : $DISK"
echo "----------------------------------------"

# --- License Info ---
echo "This system is based on open-source software."
echo "License        : GNU General Public License (GPL)"
echo "Freedom        : You can use, modify, and share this OS."

echo "========================================"
echo " Report Generated Successfully ✅"
echo "========================================"
