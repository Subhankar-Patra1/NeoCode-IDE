# NeoCode Fork Changes

This document outlines all the changes made to create NeoCode, a Microsoft-free fork of VS Code.

## Branding Changes

### Package Configuration (`package.json`)
- Changed name from `code-oss-dev` to `neocode`
- Updated author from "Microsoft Corporation" to "NeoCode Community"
- Updated repository URLs to point to the fork
- Updated bug report URLs

### Product Configuration (`product.json`)
- Changed application names from "Code - OSS" to "NeoCode"
- Updated all Microsoft-specific identifiers:
  - `win32DirName`: "Microsoft Code OSS" → "NeoCode"
  - `win32NameVersion`: "Microsoft Code OSS" → "NeoCode"
  - `win32AppUserModelId`: "Microsoft.CodeOSS" → "NeoCode.Editor"
  - `darwinBundleIdentifier`: "com.visualstudio.code.oss" → "com.neocode.editor"
- Updated data folder names to use `.neocode` prefix
- Updated mutex names and protocol handlers
- Updated license and issue URLs

## Telemetry Removal

### Dependencies Removed
- `@microsoft/1ds-core-js`: Microsoft telemetry core
- `@microsoft/1ds-post-js`: Microsoft telemetry posting
- `tas-client-umd`: Microsoft A/B testing client

### Built-in Extensions
- Removed all Microsoft-published built-in extensions:
  - `ms-vscode.js-debug-companion`
  - `ms-vscode.js-debug`
  - `ms-vscode.vscode-js-profile-table`

## Documentation Updates

### README.md
- Completely rewritten to reflect the fork's purpose
- Removed Microsoft branding and references
- Added build instructions
- Updated all GitHub URLs
- Simplified contribution guidelines
- Removed Microsoft-specific community links

### New Files Created
- `BUILD.md`: Comprehensive build instructions
- `FORK_CHANGES.md`: This document
- `setup.sh`: Linux/macOS setup script
- `setup.bat`: Windows setup script
- `init-fork.sh`: Git repository initialization script
- `telemetry-config.json`: Telemetry-disabled configuration

## Configuration Changes

### Telemetry Configuration
Created `telemetry-config.json` with all telemetry disabled:
- Telemetry level set to "off"
- Crash reporting disabled
- Automatic updates disabled
- Experiments disabled
- Natural language search disabled

## What Remains Unchanged

- Core editor functionality
- Extension API compatibility
- Language support
- Debugging capabilities
- Git integration
- Terminal integration
- File explorer
- Search functionality

## Building the Fork

The fork maintains full compatibility with the original VS Code build system:

1. **Prerequisites**: Node.js 18+, Python 3.x, platform-specific build tools
2. **Setup**: Run `./setup.sh` (Linux/macOS) or `setup.bat` (Windows)
3. **Development**: Use `npm run watch` for live reloading
4. **Production**: Use standard VS Code build commands

## Extension Compatibility

The fork maintains full compatibility with VS Code extensions from:
- Visual Studio Code Marketplace
- Open VSX Registry
- Local .vsix files

## License

The fork maintains the original MIT license while removing Microsoft-specific branding and proprietary components.

## Future Considerations

- Consider replacing Microsoft-owned extension marketplace with Open VSX
- Evaluate removing any remaining Microsoft-specific code paths
- Consider adding community-driven features
- Implement independent update mechanism
- Create independent crash reporting (optional)

## Notes for Fork Maintainers

1. Update all URLs in configuration files to point to your repository
2. Consider setting up CI/CD for automated builds
3. Monitor upstream VS Code changes for security updates
4. Maintain documentation for differences from upstream
5. Consider creating a community forum or Discord server