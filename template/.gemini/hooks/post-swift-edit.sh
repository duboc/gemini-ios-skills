#!/bin/bash

# Post-edit hook for Swift files
# Runs SwiftLint and swift-format after editing Swift files

# Get the file path from the environment or argument
FILE="${1:-$GEMINI_EDITED_FILE}"

# Only process Swift files
if [[ "$FILE" != *.swift ]]; then
    exit 0
fi

# Run SwiftLint if available and configured
if command -v swiftlint &> /dev/null && [ -f ".swiftlint.yml" ]; then
    echo "Running SwiftLint..."
    swiftlint lint --path "$FILE" --quiet 2>&1 | head -5
fi

# Run swift-format if available
if command -v swift-format &> /dev/null; then
    echo "Checking formatting..."
    swift-format lint "$FILE" 2>&1 | head -3
fi
