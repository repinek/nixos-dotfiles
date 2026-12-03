{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.gaming.gamemode.system;
in {
  options.modules.gaming.gamemode.system.enable = mkEnableOption "GameMode";

  config = mkIf cfg.enable {
    programs.gamemode = {
      enable = true;
      settings = {
        general.renice = 10;
        custom = {
          start = "${pkgs.libnotify}/bin/notify-send 'GameMode started'";
          end = "${pkgs.libnotify}/bin/notify-send 'GameMode ended'";
        };
      };
    };

    programs.steam.extraPackages = [pkgs.gamemode];
  };
}
