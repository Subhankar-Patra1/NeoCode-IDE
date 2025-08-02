#!/bin/bash

# NeoCode Launch Script
# This script launches NeoCode with proper branding and configuration

echo "🚀 Launching NeoCode..."

# Set environment variables for NeoCode
export VSCODE_DEV=1
export ELECTRON_RUN_AS_NODE=
export VSCODE_CLI=1

# Check if compiled
if [ ! -d "out" ]; then
    echo "⚠️  NeoCode not compiled. Running compilation first..."
    npm run compile
    if [ $? -ne 0 ]; then
        echo "❌ Compilation failed"
        exit 1
    fi
fi

# Launch with NeoCode branding
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    ./scripts/code.sh "$@"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    ./scripts/code.sh "$@"
else
    # Windows (Git Bash/WSL)
    ./scripts/code.sh "$@"
fi

echo "✅ NeoCode launched successfully"