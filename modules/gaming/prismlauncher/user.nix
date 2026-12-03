{
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.gaming.prismlauncher.user;
in {
  options.modules.gaming.prismlauncher.user.enable = mkEnableOption "Prism Launcher";

  config = mkIf cfg.enable {
    programs.prismlauncher = {
      enable = true;
    };
  };
}
