#!/bin/bash
set -e

echo "=== CI Build Script ==="
echo "Simulating multi-repo build pipeline..."
echo

# Clean previous artifacts
echo "Cleaning previous artifacts..."
rm -rf local-feed/* bin/*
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
echo "Adding timestamps using timestamper..."
./bin/timestamper test-data.txt
./bin/timestamper test-data.txt
./bin/timestamper test-data.txt

echo "Analyzing timestamps using timestamps tool..."
./bin/timestamps -n 3 test-data.txt

echo
echo "=== Build Complete ==="
echo "Artifacts available in:"
echo "  - Packages: local-feed/"
echo "  - Tools: bin/"
ls -la local-feed/
ls -la bin/