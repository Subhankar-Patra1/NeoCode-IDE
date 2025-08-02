# Building NeoCode

This guide will help you build NeoCode from source.

## Prerequisites

- Node.js (version 18.x or higher)
- npm or yarn
- Python 3.x
- Git
- C++ build tools (platform-specific)

### Platform-specific requirements:

**Windows:**
- Visual Studio Build Tools or Visual Studio Community
- Windows SDK

**macOS:**
- Xcode Command Line Tools

**Linux:**
- build-essential package
- libx11-dev, libxkbfile-dev, libsecret-1-dev, libnotify-dev

## Building

1. Clone the repository:
```bash
git clone https://github.com/Subhankar-Patra1/NeoCode-IDE.git
cd NeoCode-IDE
```

2. Install dependencies:
```bash
npm install
```

3. Build the editor:
```bash
npm run compile
```

4. Run the editor:
```bash
./scripts/code.sh  # Linux/macOS
./scripts/code.bat # Windows
```

## Development

For development with live reloading:

```bash
npm run watch
```

Then in another terminal:
```bash
./scripts/code.sh --dev
```

## Building Packages

To create distributable packages:

```bash
npm run gulp -- vscode-[platform]-[arch]
```

Where platform can be `win32`, `linux`, or `darwin` and arch can be `x64`, `arm64`, etc.

## Notes

- The first build may take 10-30 minutes depending on your system
- Subsequent builds will be faster due to caching
- Make sure you have at least 8GB of RAM available during build
- The built editor will be Microsoft-free and use the NeoCode branding