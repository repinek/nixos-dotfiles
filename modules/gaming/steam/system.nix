{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.gaming.steam.system;
in {
  options.modules.gaming.steam.system.enable = mkEnableOption "Steam";

  config = mkIf cfg.enable {
    programs.steam = {
      enable = true;
      protontricks.enable = true;
    };
  };
}
