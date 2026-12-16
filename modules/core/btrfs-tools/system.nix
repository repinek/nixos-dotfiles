{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.core.btrfsTools.system;
in {
  options.modules.core.btrfsTools.system.enable = mkEnableOption "Btrfs tools";

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      btrfs-progs # Btrfs utilities
      btrfs-list # Tree-style Btrfs subvolume viewer
    ];
  };
}
