#!/bin/bash
set -e

echo "Building Timestamps tool..."

# Pack the tool
dotnet pack -c Release -o ../local-feed

# Install the tool locally
dotnet tool install --add-source ../local-feed --tool-path ../bin Timestamps

# Export environment variables for CI
export TIMESTAMPS_PACKAGE_PATH="../local-feed/Timestamps.1.0.0.nupkg"
export TIMESTAMPS_TOOL_PATH="../bin/timestamps"

echo "Timestamps tool built, packed, and installed"
echo "Package: $TIMESTAMPS_PACKAGE_PATH"
echo "Tool installed at: $TIMESTAMPS_TOOL_PATH"