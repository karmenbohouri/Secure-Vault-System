#!/bin/bash

# CyberSec Ops: Step 3 - Vault Operations
# This script provides a menu-driven interface for vault operations

VAULT_DIR="$HOME/secure_vault"

# Check if vault exists
if [ ! -d "$VAULT_DIR" ]; then
    echo "ERROR: secure_vault directory not found!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

# Function to display menu
show_menu() {
    echo ""
    echo "=========================================="
    echo "SECURE VAULT OPERATIONS"
    echo "=========================================="
    echo "1. Add Secret"
    echo "2. Update Secret"
    echo "3. Add Log Entry"
    echo "4. Access Keys"
    echo "5. Exit"
    echo "=========================================="
}

# Main loop
while true; do
    show_menu
    read -p "Select option (1-5): " choice
    
    case $choice in
        1)
            # Add Secret
            echo ""
            read -p "Enter new secret to add: " secret
            if [[ -n "$secret" ]]; then
                echo "$secret" >> "$VAULT_DIR/secrets.txt"
                echo "SUCCESS: Secret added successfully!"
            else
                echo "ERROR: No secret provided."
            fi
            ;;
        
        2)
            # Update Secret
            echo ""
            read -p "Enter secret to find: " old_secret
            read -p "Enter replacement secret: " new_secret
            
            if [[ -n "$old_secret" && -n "$new_secret" ]]; then
                # Check if pattern exists before replacing
                if grep -q "$old_secret" "$VAULT_DIR/secrets.txt"; then
                    sed -i "s/$old_secret/$new_secret/g" "$VAULT_DIR/secrets.txt"
                    echo "SUCCESS: Secret updated successfully!"
                else
                    echo "No match found."
                fi
            else
                echo "ERROR: Both fields are required."
            fi
            ;;
        
        3)
            # Add Log Entry
            echo ""
            read -p "Enter log message: " log_msg
            if [[ -n "$log_msg" ]]; then
                timestamp=$(date '+%Y-%m-%d %H:%M:%S')
                echo "[$timestamp] $log_msg" >> "$VAULT_DIR/logs.txt"
                echo "SUCCESS: Log entry added successfully!"
            else
                echo "ERROR: No log message provided."
            fi
            ;;
        
        4)
            # Access Keys - Always Denied
            echo ""
            echo "ACCESS DENIED"
            ;;
        
        5)
            # Exit
            echo ""
            echo "Exiting Secure Vault Operations..."
            echo "Stay secure!"
            exit 0
            ;;
        
        *)
            # Invalid option
            echo ""
            echo "ERROR: Invalid option. Please select 1-5."
            ;;
    esac
done 
