{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.desktop.noctalia.user;
  mkHiddenDesktopFile = import ../../../lib/mk-hidden-desktop-file.nix;
in {
  options.modules.desktop.noctalia.user.enable = mkEnableOption "Noctalia";

  imports = [
    ./settings.nix
    ./templates/fastfetch.nix
    ./templates/niri-overview.nix
    ./templates/wallpaper.nix
  ];

  config = mkIf cfg.enable {
    programs.noctalia = {
      enable = true;

      # Run as a systemd service
      systemd.enable = true;
    };

    xdg.dataFile = mkHiddenDesktopFile "dev.noctalia.Noctalia.desktop" "Noctalia";
  };
}
