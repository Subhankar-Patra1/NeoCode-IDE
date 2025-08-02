#!/bin/bash

# NeoCode Setup Script
# This script helps set up the development environment for NeoCode

echo "🚀 Setting up NeoCode development environment..."

# Check Node.js version
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js version 18+ is required. Current version: $(node -v)"
    exit 1
fi

echo "✅ Node.js version: $(node -v)"

# Check Python
if ! command -v python3 &> /dev/null && ! command -v python &> /dev/null; then
    echo "❌ Python is not installed. Please install Python 3.x first."
    exit 1
fi

echo "✅ Python is available"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✅ Dependencies installed successfully"

# Compile the project
echo "🔨 Compiling NeoCode..."
npm run compile

if [ $? -ne 0 ]; then
    echo "❌ Compilation failed"
    exit 1
fi

echo "✅ Compilation completed successfully"

echo ""
echo "🎉 Setup complete! You can now run NeoCode with:"
echo "   ./scripts/code.sh"
echo ""
echo "For development with live reloading:"
echo "   npm run watch"
echo "   ./scripts/code.sh --dev"