{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.programs.messengers.nheko.user;
in {
  options.modules.programs.messengers.nheko.user.enable = mkEnableOption "nheko - Matrix client";

  config = mkIf cfg.enable {
    programs.nheko = {
      enable = true;
    };
  };
}
