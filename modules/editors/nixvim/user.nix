{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.editors.nixvim.user;
  mkHiddenDesktopFile = import ../../../lib/mk-hidden-desktop-file.nix;
in {
  options.modules.editors.nixvim.user.enable = mkEnableOption "nixvim - neovim for nix";

  config = mkIf cfg.enable {
    programs.nixvim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      imports = [
        ./colorscheme.nix
        ./keymaps.nix
        ./options.nix

        ./plugins/lualine.nix
        ./plugins/obsidian.nix
        ./plugins/telescope.nix
        ./plugins/transparency.nix
      ];
    };

    xdg.dataFile = mkHiddenDesktopFile "nvim.desktop" "Neovim wrapper";
  };
}
