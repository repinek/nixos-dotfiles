{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.shell.starship.system;
in {
  options.modules.shell.starship.system.enable = mkEnableOption "Starship";

  config = mkIf cfg.enable {
    # NixOS options also apply to root
    programs.starship = {
      enable = true;
      presets = ["plain-text-symbols"];

      settings.git_status = {
        conflicted = "conflict ";
        stashed = "stash ";
        deleted = "del ";
        renamed = "ren ";
        modified = "mod ";
        staged = "stg ";
        untracked = "new ";
        ahead = "ahead ";
        behind = "behind ";
        diverged = "diverged ";
      };
    };
  };
}
