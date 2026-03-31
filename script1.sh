#!/bin/bash

echo "======================================"
echo "       WELCOME TO LINUX SYSTEM         "
echo "======================================"

# Linux distribution name
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "Distribution: $PRETTY_NAME"
else
    echo "Distribution: Unknown"
fi

# Kernel version
echo "Kernel Version: $(uname -r)"

# Current user and home directory
echo "Logged-in User: $USER"
echo "Home Directory: $HOME"
# System uptime
echo "System Uptime: $(uptime -p)"

# Current date and time
echo "Current Date & Time: $(date)"

# Open-source license message
echo "License: This system is generally distributed under the GNU General Public License (GPL)."

echo "======================================"
echo "        Have a great day! 🚀           "
echo "======================================"
