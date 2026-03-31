#!/bin/bash
# Script 3: Disk and Permission Auditor

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "----------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Get permissions, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        
        # Get directory size
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done
echo "----------------------"
echo "Software Config Directory Check"
echo "----------------------"

# Ask user for software name
echo "Enter software name (e.g. nginx, apache2, mysql): "
read SOFTWARE

# Common config directory paths
CONFIG_PATHS=("/etc/$SOFTWARE" "/etc/${SOFTWARE}.d" "/usr/local/etc/$SOFTWARE")

FOUND=0

for CONF in "${CONFIG_PATHS[@]}"; do
    if [ -d "$CONF" ]; then
        PERMS=$(ls -ld "$CONF" | awk '{print $1, $3, $4}')
        echo "Config directory found: $CONF"
        echo "Permissions: $PERMS"
        FOUND=1
    fi
done

if [ $FOUND -eq 0 ]; then
    echo "No config directory found for $SOFTWARE in common locations."
fi
