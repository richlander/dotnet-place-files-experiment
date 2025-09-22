#!/bin/bash
set -e

echo "Building Timestamps tool..."

# Publish the tool with Native AOT (no separate debug files)
dotnet publish -c Release -o ../$BIN_PATH --self-contained -r linux-x64

# Export environment variables for CI
export TIMESTAMPS_BINARY_PATH="../$BIN_PATH/timestamps"

echo "Timestamps tool built and published"
echo "Binary at: $TIMESTAMPS_BINARY_PATH"
