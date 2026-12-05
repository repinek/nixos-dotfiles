{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.desktop.niri.system;
in {
  options.modules.desktop.niri.system.enable = mkEnableOption "Niri";

  config = mkIf cfg.enable {
    programs.niri = {
      enable = true;
      useNautilus = false; # Not sure actually
    };
  };
}
