#!/bin/bash
set -e

echo "=== Cleaning Build Artifacts ==="

# Clean artifacts directory
echo "Cleaning _artifacts..."
rm -rf _artifacts/

# Clean local feed
echo "Cleaning _local-feed..."
rm -rf _local-feed/

# Clean bin directory
echo "Cleaning _bin..."
rm -rf _bin/


echo "Clean complete!"