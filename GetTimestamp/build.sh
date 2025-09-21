#!/bin/bash
set -e

echo "Building GetTimestamp library..."

# Build and pack the library
dotnet pack -c Release -o ../local-feed

# Export environment variables for CI
export GETTIMESTAMP_PACKAGE_PATH="../local-feed/GetTimestamp.1.0.0.nupkg"
export GETTIMESTAMP_FEED_PATH="../local-feed"

echo "GetTimestamp library built and packed to local-feed"
echo "Package: $GETTIMESTAMP_PACKAGE_PATH"
echo "Feed: $GETTIMESTAMP_FEED_PATH"