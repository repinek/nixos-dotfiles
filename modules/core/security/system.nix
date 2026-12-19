{
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.core.security.system;
in {
  options.modules.core.security.system.enable = mkEnableOption "Security";

  config = mkIf cfg.enable {
    security = {
      polkit.enable = true; # Control system-wide privileges

      # Use sudo-rs instead sudo
      # I'm not okay when my sudo command have 500k lines codebase
      sudo.enable = false;
      sudo-rs.enable = true;
    };
  };
}
