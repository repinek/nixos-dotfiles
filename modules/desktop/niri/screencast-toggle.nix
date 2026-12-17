# This written by AI
# I still can understand it tho, so I guess it's not that bad
# But script actually looks awful
{
  config,
  lib,
  pkgs,
  ...
}: let
  stateDir = "${config.xdg.stateHome}/niri";
  rulesFile = "${stateDir}/stream-privacy.kdl";

  toggleScreencast = pkgs.writeShellApplication {
    name = "niri-toggle-screencast";

    runtimeInputs = [
      config.wayland.windowManager.niri.package
      pkgs.jq
      pkgs.coreutils
      pkgs.util-linux
      pkgs.libnotify
    ];

    text = ''
      window=$(niri msg --json focused-window)
      app_id=$(jq -r '.app_id // empty' <<< "$window")
      [[ -n "$app_id" ]] || exit 0

      umask 077
      state_dir=${lib.escapeShellArg stateDir}
      rules_file=${lib.escapeShellArg rulesFile}
      state_file="$state_dir/blocked-apps.json"
      mkdir -p "$state_dir"

      exec 9>"$state_dir/stream-privacy.lock"
      flock 9

      [[ -f "$state_file" ]] || printf '[]\n' > "$state_file"
      temp_dir=$(mktemp -d "$state_dir/.stream-privacy.XXXXXX")
      trap 'rm -rf -- "$temp_dir"' EXIT

      jq --arg app_id "$app_id" '
        if index($app_id) == null then . + [$app_id]
        else map(select(. != $app_id)) end
      ' "$state_file" > "$temp_dir/blocked-apps.json"

      jq -r '
        def regex_escape:
          split("")
          | map(. as $char
              | if ("\\.^$|?*+()[]{}" | contains($char))
                then "\\" + $char else $char end)
          | join("");

        .[]
        | ("^" + regex_escape + "$" | @json) as $pattern
        | "window-rule {\n    match app-id=\($pattern)\n    block-out-from \"screencast\"\n}\n"
      ' "$temp_dir/blocked-apps.json" > "$temp_dir/stream-privacy.kdl"

      mv -- "$temp_dir/blocked-apps.json" "$state_file"
      mv -- "$temp_dir/stream-privacy.kdl" "$rules_file"
      niri msg action load-config-file

      if jq -e --arg app_id "$app_id" 'index($app_id) != null' "$state_file" > /dev/null; then
        printf 'Hidden from screencasts: %s\n' "$app_id"
        notify-send 'Screencast' "Hidden: $app_id" # Added by AI
      else
        printf 'Visible in screencasts: %s\n' "$app_id"
        notify-send 'Screencast' "Visible: $app_id" # Added by AI
      fi
    '';
  };
in {
  config = lib.mkIf config.modules.desktop.niri.user.enable {
    home.packages = [toggleScreencast];
  };
}
