{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.programs.throne.system;
in {
  options.modules.programs.throne.system.enable = mkEnableOption "Throne VPN client";

  config = mkIf cfg.enable {
    programs.throne = {
      enable = true;

      # https://throneproj.github.io/get_started/configuration/#tun-mode
      tunMode.enable = true;
    };

    # Added by AI: Allow the TUN DNS-over-TLS request using Throne's capability checks
    #
    # as I understand, clanker added option for `org.freedesktop.resolve1.set-dns-over-tls` too
    # which not added by default (someone just forgot or after update idk anyway)
    security.polkit.extraConfig =
      mkIf (
        config.programs.throne.tunMode.enable
        && !config.programs.throne.tunMode.setuid
        && config.services.resolved.enable
      ) ''
        polkit.addRule(function(action, subject) {
          if (action.id === "org.freedesktop.resolve1.set-dns-over-tls") {
            try {
              var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
              var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
              if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
                return polkit.Result.YES;
              } else {
                return polkit.Result.NOT_HANDLED;
              }
            } catch (e) {
              return polkit.Result.NOT_HANDLED;
            }
          }
        });
      '';
  };
}
