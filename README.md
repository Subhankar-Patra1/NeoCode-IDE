# NeoCode

[![Feature Requests](https://img.shields.io/github/issues/Subhankar-Patra1/NeoCode-IDE/feature-request.svg)](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues?q=is%3Aopen+is%3Aissue+label%3Afeature-request+sort%3Areactions-%2B1-desc)
[![Bugs](https://img.shields.io/github/issues/Subhankar-Patra1/NeoCode-IDE/bug.svg)](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues?utf8=✓&q=is%3Aissue+is%3Aopen+label%3Abug)

## The Repository

This repository is a community-driven fork of the original VS Code project, with all Microsoft branding and proprietary elements removed. We develop this modern code editor together with the community, focusing on providing a clean, fast, and unbranded alternative to VS Code. This source code is available to everyone under the standard [MIT license](https://github.com/Subhankar-Patra1/NeoCode-IDE/blob/main/LICENSE.txt).

## NeoCode

NeoCode is a modern, free, open-source code editor that combines the simplicity of a code editor with what developers need for their core edit-build-debug cycle. It provides comprehensive code editing, navigation, and understanding support along with lightweight debugging, a rich extensibility model, and seamless integration with existing tools.

This editor is built from the same proven codebase as VS Code but without any Microsoft branding, telemetry, or proprietary components. NeoCode is designed to be a clean, fast, and community-focused alternative for developers who value privacy and open-source principles.

## Building from Source

To build NeoCode from source:

1. **Prerequisites**: Node.js 18+, Python 3.x, Git, and platform-specific build tools
2. **Clone**: `git clone https://github.com/Subhankar-Patra1/NeoCode-IDE.git`
3. **Install**: `npm install`
4. **Build**: `npm run compile`
5. **Run**: `./scripts/code.sh` (Linux/macOS) or `./scripts/code.bat` (Windows)

For detailed build instructions, see [BUILD.md](BUILD.md).

## Contributing

There are many ways in which you can participate in this project, for example:

* [Submit bugs and feature requests](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues), and help us verify as they are checked in
* Review [source code changes](https://github.com/Subhankar-Patra1/NeoCode-IDE/pulls)
* Review the documentation and make pull requests for anything from typos to additional and new content

If you are interested in fixing issues and contributing directly to the code base, please follow these guidelines:

* How to build and run from source (see build instructions above)
* Follow standard coding guidelines and best practices
* Submit pull requests with clear descriptions
* Help with testing and bug verification
* Contribute to community discussions

## Feedback

* [Request a new feature](CONTRIBUTING.md)
* [File an issue](https://github.com/Subhankar-Patra1/NeoCode-IDE/issues)
* Connect with the community through GitHub Discussions
* Contribute to the project by submitting pull requests

This is a community-driven project, and we welcome all forms of contribution and feedback.

## Related Projects

Many of the core components and extensions are based on the original VS Code ecosystem. NeoCode maintains full compatibility with existing VS Code extensions while providing a Microsoft-free alternative.

## Bundled Extensions

VS Code includes a set of built-in extensions located in the [extensions](extensions) folder, including grammars and snippets for many languages. Extensions that provide rich language support (code completion, Go to Definition) for a language have the suffix `language-features`. For example, the `json` extension provides coloring for `JSON` and the `json-language-features` extension provides rich language support for `JSON`.

## Development Container

This repository includes a Visual Studio Code Dev Containers / GitHub Codespaces development container.

* For [Dev Containers](https://aka.ms/vscode-remote/download/containers), use the **Dev Containers: Clone Repository in Container Volume...** command which creates a Docker volume for better disk I/O on macOS and Windows.
  * If you already have VS Code and Docker installed, you can also click [here](https://vscode.dev/redirect?url=vscode://ms-vscode-remote.remote-containers/cloneInVolume?url=https://github.com/microsoft/vscode) to get started. This will cause VS Code to automatically install the Dev Containers extension if needed, clone the source code into a container volume, and spin up a dev container for use.

* For Codespaces, install the [GitHub Codespaces](https://marketplace.visualstudio.com/items?itemName=GitHub.codespaces) extension in VS Code, and use the **Codespaces: Create New Codespace** command.

Docker / the Codespace should have at least **4 Cores and 6 GB of RAM (8 GB recommended)** to run full build. See the [development container README](.devcontainer/README.md) for more information.

## Code of Conduct

This project follows standard open-source community guidelines. Please be respectful and constructive in all interactions.

## License

Licensed under the [MIT](LICENSE.txt) license. NeoCode is a community fork with all Microsoft branding removed.
