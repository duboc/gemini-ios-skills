#!/bin/bash

# Generate and display code coverage report
# Usage: ./coverage-report.sh [result-bundle-path]

RESULT_BUNDLE="${1:-TestResults.xcresult}"

if [ ! -d "$RESULT_BUNDLE" ]; then
    echo "Error: Result bundle not found at $RESULT_BUNDLE"
    echo "Run tests first with: xcodebuild test -enableCodeCoverage YES -resultBundlePath TestResults.xcresult"
    exit 1
fi

echo "Code Coverage Report"
echo "===================="
echo ""

# Full report
xcrun xccov view --report "$RESULT_BUNDLE"

echo ""
echo "===================="
echo ""

# Files below 80% coverage
echo "Files below 80% coverage:"
xcrun xccov view --report "$RESULT_BUNDLE" 2>/dev/null | awk -F'[[:space:]]+' '
    NF >= 2 {
        coverage = $NF
        gsub(/%/, "", coverage)
        if (coverage ~ /^[0-9.]+$/ && coverage < 80) {
            print "  " $0
        }
    }
'
