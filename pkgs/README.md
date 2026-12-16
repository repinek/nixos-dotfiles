# repinek's NixOS Packages
Standatalone flake providing reusable Nix packages.

## Usage

```nix
inputs.repinek-pkgs.url = "path:./pkgs";
```

## Packages

- **ida-pro** - The world's smartest and most feature-full disassembler
Name: `ida-pro` | Version: `9.2.250908` | 🌐 [Homepage](https://hex-rays.com/ida-pro/) | 📦 [Source](./ida-pro/default.nix) | License: `unfree`
    > **NOTE:** No source included, the files must be obtained externally and added to the Nix store manually via `nix-store --add-fixed`.   

- **ida-pro-mcp** - AI-powered reverse engineering assistant that bridges IDA Pro with language models through MCP
Name: `ida-pro-mcp` | Version: `0-unstable-2026-07-30` | 🌐 [Homepage](https://github.com/mrexodia/ida-pro-mcp) | 📦 [Source](./ida-pro-mcp/default.nix) | License: `MIT`

- **il2cpp-inspector-redux** - A powerful automated tool for reverse engineering Unity IL2CPP binaries
Name: `il2cpp-inspector-redux` | Version: `2026.02` | 🌐 [Homepage](https://github.com/LukeFZ/Il2CppInspectorRedux) | 📦 [Source](./il2cpp-inspector-redux/default.nix) | License: `AGPLv3`
