{
  pkgs,
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.modules.editors.neovim.user;
  mkHiddenDesktopFile = import ../../../lib/mk-hidden-desktop-file.nix;
in {
  options.modules.editors.neovim.user.enable = mkEnableOption "NeoVim";

  config = mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      plugins = with pkgs.vimPlugins; [
        lualine-nvim
        rose-pine
        obsidian-nvim
        telescope-nvim
        plenary-nvim # nvim-tree-lua, telescope-nvim, obsidian-nvim dependency
        telescope-fzf-native-nvim # telescope-nvim dependency
        project-nvim # works with telescope-nvim
        nvim-tree-lua
        nvim-web-devicons # nvim-tree-lua, telescope-nvim dependency
      ];

      extraPackages = with pkgs; [
        ripgrep # obsidian-nvim, telescope-nvim dependency
        fd # project-nvim, telescope-nvim dependency
      ];
    };

    xdg.configFile."nvim/init.lua".source = ./init.lua;
    xdg.configFile."nvim/lua/config/keybinds.lua".source = ./lua/config/keybinds.lua;
    xdg.configFile."nvim/lua/config/options.lua".source = ./lua/config/options.lua;

    # Plugins
    xdg.configFile."nvim/lua/plugins/colorscheme.lua".source = ./lua/plugins/colorscheme.lua;
    xdg.configFile."nvim/lua/plugins/lualine.lua".source = ./lua/plugins/lualine.lua;
    xdg.configFile."nvim/lua/plugins/obsidian.lua".source = ./lua/plugins/obsidian.lua;
    xdg.configFile."nvim/lua/plugins/telescope.lua".source = ./lua/plugins/telescope.lua;
    xdg.configFile."nvim/lua/plugins/project.lua".source = ./lua/plugins/project.lua;
    xdg.configFile."nvim/lua/plugins/tree.lua".source = ./lua/plugins/tree.lua;

    xdg.dataFile = mkHiddenDesktopFile "org.neovim.nvim.desktop" "Neovim wrapper" // mkHiddenDesktopFile "gvim.desktop" "GVim";
  };
}
