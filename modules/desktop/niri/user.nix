{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.desktop.niri.user;
in {
  imports = [./screencast-toggle.nix];

  options.modules.desktop.niri.user.enable = mkEnableOption "Niri";

  config = mkIf cfg.enable {
    wayland.windowManager.niri = {
      enable = true;

      # Niri systemd units
      systemd.enable = true;

      # In enable it should enable all portals
      portalPackage = null;

      extraConfig = builtins.readFile ./config.kdl;
    };
  };
}
