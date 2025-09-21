#!/bin/bash
set -e

echo "Building Timestamper tool..."

# Pack the tool
dotnet pack -c Release -o ../local-feed

# Install the tool locally
dotnet tool install --add-source ../local-feed --tool-path ../bin Timestamper

# Export environment variables for CI
export TIMESTAMPER_PACKAGE_PATH="../local-feed/Timestamper.1.0.0.nupkg"
export TIMESTAMPER_TOOL_PATH="../bin/timestamper"

echo "Timestamper tool built, packed, and installed"
echo "Package: $TIMESTAMPER_PACKAGE_PATH"
echo "Tool installed at: $TIMESTAMPER_TOOL_PATH"