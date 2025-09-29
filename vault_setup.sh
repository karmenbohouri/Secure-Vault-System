#!/bin/bash

# CyberSec Ops: Step 1 - Vault Setup
# This script creates the secure vault directory structure

echo " Initializing Secure Vault System..."
echo ""

# Create the secure_vault directory in user's home
VAULT_DIR="$HOME/secure_vault"
mkdir -p "$VAULT_DIR"

# Create the three required files with welcome messages
echo "Encryption keys storage - DO NOT SHARE" > "$VAULT_DIR/keys.txt"
echo "Confidential secrets vault - RESTRICTED ACCESS" > "$VAULT_DIR/secrets.txt"
echo "Security audit log - System initialized on $(date)" > "$VAULT_DIR/logs.txt"

# Print success message
echo " Secure Vault created successfully at: $VAULT_DIR"
echo ""
echo " Vault Contents:"
echo ""

# List all files in long format
ls -l "$VAULT_DIR"

echo ""
echo " Vault setup complete!"
