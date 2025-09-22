#!/bin/bash
set -e

echo "Building GetTimestamp library..."

# Build and pack the library
dotnet pack -c Release -o ../$LOCAL_FEED

# Export environment variables for CI
export GETTIMESTAMP_PACKAGE_PATH="../$LOCAL_FEED/GetTimestamp.1.0.0.nupkg"
export GETTIMESTAMP_FEED_PATH="../$LOCAL_FEED"
echo "GetTimestamp library built and packed to $LOCAL_FEED"
echo "Package: $GETTIMESTAMP_PACKAGE_PATH"
echo "Feed: $GETTIMESTAMP_FEED_PATH"
