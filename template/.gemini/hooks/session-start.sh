#!/bin/bash

# Session start hook for Gemini CLI
# Displays project information when a session begins

echo "=== iOS Development Session ==="

# Project name from directory
PROJECT_NAME=$(basename "$(pwd)")
echo "Project: $PROJECT_NAME"

# Swift version
if command -v swift &> /dev/null; then
    SWIFT_VERSION=$(swift --version 2>&1 | head -1)
    echo "Swift: $SWIFT_VERSION"
fi

# Xcode version
if command -v xcodebuild &> /dev/null; then
    XCODE_VERSION=$(xcodebuild -version 2>&1 | head -1)
    echo "Xcode: $XCODE_VERSION"
fi

# Check for SwiftLint
if command -v swiftlint &> /dev/null; then
    echo "SwiftLint: Available"
else
    echo "SwiftLint: Not installed (optional)"
fi

# Check simulator status
if command -v xcrun &> /dev/null; then
    BOOTED_SIM=$(xcrun simctl list devices | grep "Booted" | head -1)
    if [ -n "$BOOTED_SIM" ]; then
        echo "Simulator: $BOOTED_SIM"
    else
        echo "Simulator: No simulator running"
    fi
fi

# Detect project type
if [ -f "Package.swift" ]; then
    echo "Project Type: Swift Package"
elif ls *.xcworkspace 1> /dev/null 2>&1; then
    WORKSPACE=$(ls *.xcworkspace | head -1)
    echo "Project Type: Workspace ($WORKSPACE)"
elif ls *.xcodeproj 1> /dev/null 2>&1; then
    PROJECT=$(ls *.xcodeproj | head -1)
    echo "Project Type: Xcode Project ($PROJECT)"
else
    echo "Project Type: Unknown"
fi

echo "================================"
