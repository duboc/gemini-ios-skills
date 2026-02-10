#!/bin/bash

# Run all tests with coverage
# Usage: ./run-tests.sh [scheme] [simulator]

SCHEME="${1:-MyApp}"
SIMULATOR="${2:-iPhone 15}"

echo "Running tests for scheme: $SCHEME"
echo "Simulator: $SIMULATOR"

xcodebuild test \
    -scheme "$SCHEME" \
    -destination "platform=iOS Simulator,name=$SIMULATOR" \
    -enableCodeCoverage YES \
    -resultBundlePath TestResults.xcresult \
    2>&1 | tee test_output.txt

# Check result
if [ $? -eq 0 ]; then
    echo "All tests passed!"

    # Show coverage summary if available
    if [ -d "TestResults.xcresult" ]; then
        echo ""
        echo "Coverage Summary:"
        xcrun xccov view --report TestResults.xcresult 2>/dev/null | head -20
    fi
else
    echo "Some tests failed. Check test_output.txt for details."
    exit 1
fi
