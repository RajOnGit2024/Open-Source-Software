#!/bin/bash
# Script 2: FOSS Package Inspector

# Ask user for package name
echo "Enter package name (e.g. httpd, mysql, vlc, firefox): "
read PACKAGE

echo "--------------------------------------"

# Check if system uses RPM or DPKG
if command -v rpm &>/dev/null; then
    # RPM-based system
    if rpm -q $PACKAGE &>/dev/null; then
        echo "$PACKAGE is installed."
        rpm -qi $PACKAGE | grep -E 'Name|Version|License|Summary'
    else
        echo "$PACKAGE is NOT installed."
    fi
elif command -v dpkg &>/dev/null; then
    # DPKG-based system
    if dpkg -l | grep -w $PACKAGE &>/dev/null; then
        echo "$PACKAGE is installed."
        dpkg -s $PACKAGE | grep -E 'Package|Version|License|Description'
    else
        echo "$PACKAGE is NOT installed."
    fi

else
    echo "Unsupported package manager."
fi
echo "--------------------------------------"

# Case statement for description
case $PACKAGE in
    httpd)
        echo "Apache HTTP Server: the web server that built the open internet."
        ;;
    mysql)
        echo "MySQL: open source database powering millions of applications."
        ;;
    vlc)
        echo "VLC: a versatile open-source media player for all formats."
        ;;
    firefox)
        echo "Firefox: a privacy-focused open-source web browser."
        ;;
    git)
        echo "Git: distributed version control system for tracking code changes."
        ;;
    *)
echo "No description available for this package."
        ;;
esac
