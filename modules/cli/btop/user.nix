{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.cli.btop.user;
in {
  options.modules.cli.btop.user.enable = mkEnableOption "btop";

  config = mkIf cfg.enable {
    programs.btop = {
      enable = true;

      settings = {
        color_theme = "noctalia";
        theme_background = false;
        vim_keys = true;

        # In tree-view, always accumulate child process resources in the parent process.
        proc_aggregate = true;
      };
    };
  };
}
