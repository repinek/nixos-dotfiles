{
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.gaming.mangohud.user;
in {
  options.modules.gaming.mangohud.user.enable = mkEnableOption "mangohud";

  config = mkIf cfg.enable {
    programs.mangohud = {
      enable = true;
    };
  };
}
