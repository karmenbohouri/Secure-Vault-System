#!/bin/bash

# CyberSec Ops: Step 4 - Vault Monitoring
# This script monitors the security status of vault files

VAULT_DIR="$HOME/secure_vault"
REPORT_FILE="$VAULT_DIR/vault_report.txt"

# Check if vault exists
if [ ! -d "$VAULT_DIR" ]; then
    echo "ERROR: secure_vault directory not found!"
    echo "Please run vault_setup.sh first."
    exit 1
fi

# Function to check if permissions are more open than 644
check_security_risk() {
    local perm=$1
    # Extract numeric permission (e.g., from -rw-r--r-- get 644)
    local owner_perm=$(echo "$perm" | cut -c2-4)
    local group_perm=$(echo "$perm" | cut -c5-7)
    local other_perm=$(echo "$perm" | cut -c8-10)
    
    # Convert to numeric
    local numeric=""
    for section in "$owner_perm" "$group_perm" "$other_perm"; do
        local val=0
        [[ $section == *"r"* ]] && ((val+=4))
        [[ $section == *"w"* ]] && ((val+=2))
        [[ $section == *"x"* ]] && ((val+=1))
        numeric="${numeric}${val}"
    done
    
    # Check if more permissive than 644
    # More permissive means: owner has execute (7,5), group has write (6,7), or other has write/execute (>4)
    local o=$(echo $numeric | cut -c1)
    local g=$(echo $numeric | cut -c2)
    local ot=$(echo $numeric | cut -c3)
    
    if [ $o -gt 6 ] || [ $g -gt 4 ] || [ $ot -gt 4 ]; then
        return 0  # Security risk detected
    else
        return 1  # No security risk
    fi
}

# Start report
echo "SECURE VAULT MONITORING REPORT" > "$REPORT_FILE"
echo "Generated: $(date '+%Y-%m-%d %H:%M:%S')" >> "$REPORT_FILE"
echo "================================================================================" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "SECURE VAULT MONITORING REPORT"
echo "Generated: $(date '+%Y-%m-%d %H:%M:%S')"
echo "================================================================================"
echo ""

# Monitor each file in the vault
for file in "$VAULT_DIR"/*.txt; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        
        # Get file information
        size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null)
        modified=$(stat -f"%Sm" -t "%Y-%m-%d %H:%M:%S" "$file" 2>/dev/null || stat -c%y "$file" 2>/dev/null | cut -d'.' -f1)
        permissions=$(ls -l "$file" | awk '{print $1}')
        
        # Display to console
        echo "File: $filename"
        echo "   Size: $size bytes"
        echo "   Last Modified: $modified"
        echo "   Permissions: $permissions"
        
        # Write to report
        echo "File: $filename" >> "$REPORT_FILE"
        echo "   Size: $size bytes" >> "$REPORT_FILE"
        echo "   Last Modified: $modified" >> "$REPORT_FILE"
        echo "   Permissions: $permissions" >> "$REPORT_FILE"
        
        # Check for security risks
        if check_security_risk "$permissions"; then
            echo "   WARNING: SECURITY RISK DETECTED"
            echo "   WARNING: SECURITY RISK DETECTED" >> "$REPORT_FILE"
        fi
        
        echo ""
        echo "" >> "$REPORT_FILE"
    fi
done

echo "================================================================================" >> "$REPORT_FILE"
echo "End of Report" >> "$REPORT_FILE"

echo "================================================================================"
echo "Monitoring complete!"
echo "Report saved to: $REPORT_FILE"
