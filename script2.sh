#!/bin/bash
# Script 2: Simple FOSS Package Inspector (WSL)

read -p "Enter package name: " PACKAGE

echo "Checking package: $PACKAGE"
echo "-----------------------------"

# Check if package is installed
if dpkg -l | grep -qw $PACKAGE
then
    echo "$PACKAGE is installed ✅"
    
    # Show version
    dpkg -s $PACKAGE | grep Version
else
    echo "$PACKAGE is NOT installed ❌"
fi

echo "-----------------------------"

# Simple description using case
case $PACKAGE in
    git)
        echo "Git: tool used to track code changes and collaboration"
        ;;
    python3)
        echo "Python: programming language used worldwide"
        ;;
    curl)
        echo "Curl: tool to transfer data from internet"
        ;;
    *)
        echo "No description available"
        ;;
esac
