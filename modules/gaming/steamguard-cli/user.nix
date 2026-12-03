{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.gaming.steamguard-cli.user;
in {
  options.modules.gaming.steamguard-cli.user.enable = mkEnableOption "Steam Guard CLI code generator";

  config = mkIf cfg.enable {
    home.packages = [pkgs.steamguard-cli];
  };
}
