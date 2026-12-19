{
  lib,
  config,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.desktop.niri.user;

  # Written by AI
  toggleFloating = pkgs.writeShellApplication {
    name = "niri-toggle-floating";
    runtimeInputs = [config.wayland.windowManager.niri.package pkgs.jq];

    text = ''
      window=$(niri msg --json focused-window)
      id=$(jq -r '.id // empty' <<< "$window")
      [[ -n "$id" ]] || exit 0

      floating=$(jq -r '.is_floating' <<< "$window")
      niri msg action toggle-window-floating --id "$id"
      if [[ "$floating" == false ]]; then
        niri msg action set-window-width --id "$id" 1200
        niri msg action set-window-height --id "$id" 700
        niri msg action center-window --id "$id"
      else
        focused_id=$(niri msg --json focused-window | jq -r '.id // empty')
        if [[ "$focused_id" == "$id" ]]; then
          niri msg action set-column-width 50%
        fi
      fi
    '';
  };
in {
  imports = [./screencast-toggle.nix];

  options.modules.desktop.niri.user.enable = mkEnableOption "Niri";

  config = mkIf cfg.enable {
    home.packages = [toggleFloating];

    wayland.windowManager.niri = {
      enable = true;

      # Niri systemd units
      systemd.enable = true;

      # In enable it should enable all portals
      portalPackage = null;

      extraConfig = builtins.readFile ./config.kdl;
    };
  };
}
