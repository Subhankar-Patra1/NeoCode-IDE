#!/bin/bash

# Initialize NeoCode Fork
# This script helps set up a new git repository for your fork

echo "🔧 Initializing NeoCode fork..."

# Remove existing git history
if [ -d ".git" ]; then
    echo "🗑️  Removing existing git history..."
    rm -rf .git
fi

# Initialize new git repository
echo "📝 Initializing new git repository..."
git init

# Add all files
echo "📁 Adding files to repository..."
git add .

# Create initial commit
echo "💾 Creating initial commit..."
git commit -m "Initial commit: NeoCode fork

- Removed Microsoft branding and telemetry
- Updated product configuration with NeoCode branding
- Added build instructions
- Created setup scripts"

echo ""
echo "✅ Fork initialized successfully!"
echo ""
echo "Next steps:"
echo "1. Create a new repository on GitHub (e.g., 'neocode')"
echo "2. Add your remote: git remote add origin https://github.com/Subhankar-Patra1/NeoCode-IDE.git"
echo "3. Push to GitHub: git push -u origin main"
echo ""
echo "Don't forget to update the URLs in:"
echo "- package.json"
echo "- product.json" 
echo "- README.md"
echo "- BUILD.md"