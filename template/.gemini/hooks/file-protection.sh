#!/bin/bash

# Pre-edit hook to protect sensitive files
# Prevents accidental edits to secrets and configuration files

# Get the file path from the environment or argument
FILE="${1:-$GEMINI_TARGET_FILE}"

# List of protected patterns
PROTECTED_PATTERNS=(
    ".env"
    ".env.*"
    "Secrets.swift"
    "**/Secrets.swift"
    "GoogleService-Info.plist"
    ".git/*"
    "Podfile.lock"
    "Package.resolved"
    "*.xcodeproj/project.pbxproj"
)

# Check if file matches any protected pattern
for pattern in "${PROTECTED_PATTERNS[@]}"; do
    if [[ "$FILE" == $pattern ]]; then
        echo "ERROR: File '$FILE' is protected and cannot be modified."
        echo "This file contains sensitive data or is auto-generated."
        echo "If you need to modify it, please do so manually."
        exit 1
    fi
done

exit 0
