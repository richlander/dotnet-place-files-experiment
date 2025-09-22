#!/bin/bash
set -e

echo "Building Timestamper tool..."

# Pack the tool
dotnet pack -c Release -o ../$LOCAL_FEED

# Install the tool locally (uninstall first if already installed)
dotnet tool uninstall --tool-path ../$BIN_PATH Timestamper.linux-x64 || true
dotnet tool install --source ../$LOCAL_FEED --tool-path ../$BIN_PATH Timestamper.linux-x64

# Export environment variables for CI
export TIMESTAMPER_PACKAGE_PATH="../$LOCAL_FEED/Timestamper.linux-x64.1.0.0.nupkg"
export TIMESTAMPER_TOOL_PATH="../$BIN_PATH/timestamper"

echo "Timestamper tool built, packed, and installed"
echo "Package: $TIMESTAMPER_PACKAGE_PATH"
echo "Tool installed at: $TIMESTAMPER_TOOL_PATH"
