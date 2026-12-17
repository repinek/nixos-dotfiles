{
  config,
  lib,
  ...
}: with lib;
let
  cfg = config.modules.cli.yazi.user;
in {
  options.modules.cli.yazi.user.enable = mkEnableOption "yazi";

  config = mkIf cfg.enable {
    programs.yazi = {
      enable = true;
    };
  };
}
