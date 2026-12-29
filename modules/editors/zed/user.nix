{
  lib,
  config,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.editors.zed.user;
in {
  options.modules.editors.zed.user.enable = mkEnableOption "Zed editor";

  config = mkIf cfg.enable {
    programs.zed-editor = {
      enable = true;

      mutableUserSettings = true; # Just for changing themes

      extensions = [
        # Languages
        "nix" # Nix support
        "lua" # Lua support
        "markdown-oxide" # PKM Markdown Language Server
        "xml" # XML syntax support
        "kdl" # KDL syntax highlighting
        "neocmake" # CMake grammar and LSP with NeoCMake

        # Themes
        "catppuccin" # Catppuccin Theme
        "catppuccin-black-theme" # Catppuccin Black Theme
        "everforest" # Everforest Theme
        "rose-pine-theme" # Rose Pine

        # Etc
        # "wakatime" # WakaTime support
      ];

      # These keys so weird sometimes...
      userSettings = {
        # General
        telemetry = {
          diagnostics = false;
          metrics = false;
          anthropic_retention = false;
        };

        # Appearance
        # theme = "Rosé Pine"
        icon_theme = "Zed (Default)";

        theme_overrides."Rosé Pine" = {
          "background.appearance" = "transparent";
          background = "#191724cc";
          "editor.background" = "#00000000";
        };

        buffer_font_family = "JetBrainsMono Nerd Font Mono";
        buffer_font_size = 16;
        buffer_font_features = {
          calt = true;
          liga = true;
        };

        ui_font_family = "JetBrainsMono Nerd Font Mono";
        ui_font_size = 16;
        ui_font_features = {
          calt = true;
          liga = true;
        };

        cursor_animation.enabled = true; # Why it's .enabled lol, kinda weird

        # Keymap
        vim_mode = true;
        vim.toggle_relative_line_numbers = true;
        soft_wrap = "editor_width";

        # Editor
        autosave.after_delay.milliseconds = 3000;

        which_key = {
          enabled = true;
          delay_ms = 100;
        };
        # TODO add

        # Languages & Tools
        languages = {
          # This ass heavy lsp goes my pc crazy
          CSharp.enable_language_server = false;
          Nix = {
            language_servers = ["nixd" "!nil"]; # Use Nixd
            formatter.external = {
              command = "alejandra";
              arguments = ["--quiet" "--"];
            };
          };
          Python = {
            language_servers = ["ty" "!basedpyright"]; # Use ty
            # Use Ruff
            code_actions_on_format."source.organizeImports.ruff" = true;
            formatter.language_server.name = "ruff";
          };
          TypeScript.tab_size = 4;
          JavaScript.tab_size = 4;
        };

        lsp = {
          vtsls.settings = {
            typescript.updateImportsOnFileMove.enabled = "always";
            javascript.updateImportsOnFileMove.enabled = "always";
          };
          # Hyprland stubs
          lua-language-server.settings.Lua = {
            workspace.library = [
              "${config.wayland.windowManager.hyprland.finalPackage}/share/hypr/stubs"
              "${pkgs.neovim-unwrapped}/share/nvim/runtime"
            ];
            diagnostics.global = ["hl"];
          };
        };

        diagnostics.inline.enabled = true;

        # Window & Layout
        search.button = false;
        debugger.button = false;

        title_bar = {
          show_worktree_name = false;
          show_sign_in = false;
        };

        tabs = {
          git_status = true;
          file_icons = true;
          show_diagnostics = "errors";
        };

        tab_bar = {
          show_nav_history_buttons = true;
        };

        window_decorations = "server";

        # Panels
        collaboration_panel.button = false;

        # Terminal
        terminal = {
          font_family = "JetBrainsMono Nerd Font Mono";
          font_size = 14;
        };

        # Version Control
        git = {
          inline_blame.location = "status_bar";
        };

        # AI
        disable_ai = true;
      };

      userKeymaps = [
        # Tab for cycle in normal mode
        {
          context = "Editor && vim_mode == normal && !menu";
          bindings = {
            tab = "pane::ActivateNextItem";
            shift-tab = "pane::ActivatePreviousItem";
          };
        }

        # JK for move line in visual mode
        {
          context = "Editor && vim_mode == visual && !menu";
          bindings = {
            shift-j = "editor::MoveLineDown";
            shift-k = "editor::MoveLineUp";
          };
        }

        # Split pane with hjkl instead arrow keys
        {
          context = "Pane";
          bindings = {
            "ctrl-k h" = "pane::SplitLeft";
            "ctrl-k j" = "pane::SplitDown";
            "ctrl-k k" = "pane::SplitUp";
            "ctrl-k l" = "pane::SplitRight";
          };
        }

        # Disable arrow keys in normal and insert vim mode
        {
          context = "Editor && (vim_mode == normal || vim_mode == insert)";
          bindings = {
            up = null;
            down = null;
            left = null;
            right = null;
            ctrl-up = null;
            ctrl-down = null;
            ctrl-left = null;
            ctrl-right = null;
          };
        }
      ];
    };
  };
}
