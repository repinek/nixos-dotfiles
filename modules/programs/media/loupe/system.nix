{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.programs.media.loupe.system.dbus;
in {
  options.modules.programs.media.loupe.system.dbus.enable = mkEnableOption "Loupe D-Bus activation";

  config = mkIf cfg.enable {
    services.dbus.packages = [pkgs.loupe];
  };
}
