# 🚀 NeoCode Setup Guide

Welcome to NeoCode! This guide will help you get your Microsoft-free VS Code fork up and running.

## ✨ What is NeoCode?

NeoCode is a modern, privacy-focused fork of VS Code with:
- ❌ **No Microsoft branding** - Clean, unbranded interface
- 🚫 **No telemetry** - Your data stays private
- 🔓 **Fully open source** - Community-driven development
- 🔄 **Full compatibility** - Works with all VS Code extensions
- ⚡ **Same performance** - Built on the proven VS Code codebase

## 🛠️ Quick Setup

### Option 1: Automated Setup (Recommended)
```bash
# Linux/macOS
./setup.sh

# Windows
setup.bat
```

### Option 2: Manual Setup
```bash
# 1. Install dependencies
npm install

# 2. Compile NeoCode
npm run compile

# 3. Launch NeoCode
./launch-neocode.sh    # Linux/macOS
launch-neocode.bat     # Windows
```

## 🎯 Next Steps

### 1. Initialize Your Repository
```bash
./init-fork.sh
```

### 2. Create GitHub Repository
1. Go to GitHub and create a new repository named `neocode`
2. Add your remote:
   ```bash
   git remote add origin https://github.com/Subhankar-Patra1/NeoCode-IDE.git
   ```
3. Push your code:
   ```bash
   git push -u origin main
   ```

### 3. Update URLs (Important!)
URLs have been updated to point to your repository at:
- `package.json`
- `product.json`
- `README.md`
- `BUILD.md`
- This file

### 4. Customize Branding (Optional)
- Create custom icons in `resources/neocode-branding/`
- Choose your color scheme (see branding README)
- Update any remaining references

## 🎨 Branding Customization

NeoCode uses these identifiers:
- **Application Name**: `neocode`
- **Display Name**: `NeoCode`
- **Data Folder**: `.neocode`
- **Protocol**: `neocode://`
- **Bundle ID**: `com.neocode.editor`

## 🔧 Development

### Development Mode
```bash
# Terminal 1: Watch for changes
npm run watch

# Terminal 2: Launch with live reload
./launch-neocode.sh --dev
```

### Building Packages
```bash
# Build for your platform
npm run gulp -- vscode-[platform]-[arch]

# Examples:
npm run gulp -- vscode-win32-x64
npm run gulp -- vscode-linux-x64
npm run gulp -- vscode-darwin-x64
```

## 📁 Key Files Changed

- `package.json` - Package metadata and dependencies
- `product.json` - Application configuration and branding
- `README.md` - Project documentation
- `BUILD.md` - Build instructions
- `FORK_CHANGES.md` - Detailed change log

## 🚫 What Was Removed

- Microsoft telemetry packages (`@microsoft/1ds-*`, `tas-client-umd`)
- Microsoft-published built-in extensions
- All Microsoft branding and references
- Telemetry collection code
- Microsoft-specific update mechanisms

## ✅ What's Preserved

- Full VS Code functionality
- Extension compatibility
- Language support
- Debugging capabilities
- Git integration
- Terminal integration
- All core features

## 🆘 Troubleshooting

### Build Issues
- Ensure Node.js 18+ is installed
- Make sure Python 3.x is available
- Install platform-specific build tools
- Try `npm clean-install` if dependencies fail

### Runtime Issues
- Check that compilation completed successfully
- Verify all files are present in `out/` directory
- Try running with `--verbose` flag for more details

### Extension Issues
- NeoCode is fully compatible with VS Code extensions
- Use the same extension marketplace
- Extensions install to `.neocode/extensions/`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📞 Support

- 🐛 [Report bugs](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues)
- 💡 [Request features](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues)
- 💬 [Join discussions](https://github.com/Subhankar-Patra1/NeoCode-IDE/discussions)

---

**Enjoy your Microsoft-free coding experience with NeoCode!** 🎉