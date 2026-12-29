{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.core.development-utils.system;
in {
  options.modules.core.development-utils.system.enable = mkEnableOption "Development utils";

  config = mkIf cfg.enable {
    # I'm tired of fighting with my system
    # So I will keep it like this
    environment.systemPackages = with pkgs; [
      nixd # Nix LSP
      alejandra # Nix formatter

      gcc # GNU Compiler Collection
      gnumake
      cmake
      clang-tools
      ninja
      gdb

      pkg-config

      rustup # Rust toolchain

      # AI: remove doc
      (removeAttrs python314 ["doc"]) # For basic scripts and agents
      python314Packages.pip
      uv # Alternative Python package manager

      nodejs # Javascript runtime

      dotnet-sdk_10
    ];
  };
}
