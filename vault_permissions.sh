#!/bin/bash

# CyberSec Ops: Step 2 - Vault Permissions
# This script manages file permissions for the secure vault

VAULT_DIR="$HOME/secure_vault"

# Function to update file permissions
update_permission() {
    local file=$1
    local default_perm=$2
    
    echo "=========================================="
    echo "File: $file"
    echo "Current permissions:"
    ls -l "$VAULT_DIR/$file" | awk '{print $1, $9}'
    echo ""
    
    read -p "Update permissions? (y/n or press Enter for default): " response
    
    if [[ -z "$response" ]]; then
        # User pressed Enter - apply default
        chmod "$default_perm" "$VAULT_DIR/$file"
        echo "Applied default permission: $default_perm"
    elif [[ "$response" =~ ^[Yy]$ ]]; then
        # User wants to set custom permission
        read -p "Enter new permission (e.g., 600, 644, 755): " new_perm
        if [[ "$new_perm" =~ ^[0-7]{3}$ ]]; then
            chmod "$new_perm" "$VAULT_DIR/$file"
            echo "Permission updated to: $new_perm"
        else
            echo "ERROR: Invalid permission format. Keeping current permission."
        fi
    else
        echo "Permission unchanged"
    fi
    echo ""
}

# Check if secure_vault exists
if [ ! -d "$VAULT_DIR" ]; then
    echo "ERROR: secure_vault directory not found!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

echo "Secure Vault Permission Manager"
echo "=========================================="
echo ""

# Update permissions for each file with their default values
update_permission "keys.txt" "600"
update_permission "secrets.txt" "640"
update_permission "logs.txt" "644"

# Display final permissions
echo "=========================================="
echo "Final Vault Permissions:"
echo "=========================================="
ls -l "$VAULT_DIR"
echo ""
echo "Permission configuration complete!"
