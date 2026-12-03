{
  pkgs,
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.gaming.cemu.user;
in {
  options.modules.gaming.cemu.user.enable = mkEnableOption "Cemu - Wii U Emulator";

  config = mkIf cfg.enable {
    home.packages = [ pkgs.cemu ];
  };
}
