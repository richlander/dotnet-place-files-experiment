#!/bin/bash
set -e

echo "=== CI Build Script ==="
echo "Simulating multi-repo build pipeline..."
echo

# Set common paths
export LOCAL_FEED="_local-feed"
export BIN_PATH="_bin"

# Clean previous artifacts
echo "Cleaning previous artifacts..."
rm -rf $LOCAL_FEED/* $BIN_PATH/*
echo

# Build GetTimestamp library (simulating repo clone)
echo "Cloning repo GetTimestamp"
echo "Building GetTimestamp library..."
cd GetTimestamp
source ./build.sh
cd ..
echo

# Build Timestamper tool (simulating repo clone)
echo "Cloning repo Timestamper"
echo "Building Timestamper tool..."
cd Timestamper
source ./build.sh
cd ..
echo

# Build Timestamps tool (simulating repo clone)
echo "Cloning repo Timestamps"
echo "Building Timestamps tool..."
cd Timestamps
source ./build.sh
cd ..
echo

# Demonstrate the tools working together
echo "=== Testing Tool Integration ==="

# Use timestamper to add timestamps to test file
echo "Adding timestamps using timestamper (.NET tool)..."
./$BIN_PATH/timestamper test-data.txt
./$BIN_PATH/timestamper test-data.txt
./$BIN_PATH/timestamper test-data.txt

echo "Analyzing timestamps using timestamps (Native AOT binary)..."
./$BIN_PATH/timestamps -n 3 test-data.txt

echo
echo "=== Build Complete ==="
echo "Artifacts available in:"
echo "  - Packages: $LOCAL_FEED/ (GetTimestamp library, Timestamper tool)"
echo "  - Binaries: $BIN_PATH/ (timestamper .NET tool, timestamps Native AOT binary)"
ls -la $LOCAL_FEED/
ls -la $BIN_PATH/