{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.editors.vim.user;
  mkHiddenDesktopFile = import ../../../lib/mk-hidden-desktop-file.nix;
in {
  options.modules.editors.vim.user.enable = mkEnableOption "Vi IMproved";

  config = mkIf cfg.enable {
    programs.vim = {
      enable = true;
      # The GUI is not needed
      packageConfigurable = pkgs.vim;

      # defaultEditor = true; # nixvim used instead

      settings = {
        number = true;
        relativenumber = true;

        tabstop = 4;
        shiftwidth = 4;
        expandtab = true;

        smartcase = true;
        hidden = true;
      };
    };

    xdg.dataFile =
      mkHiddenDesktopFile "vim.desktop" "Vim"
      // mkHiddenDesktopFile "gvim.desktop" "GVim";
  };
}
