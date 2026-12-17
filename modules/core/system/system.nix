{
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.core.system;
in {
  options.modules.core.system.enable = mkEnableOption "System locale and some default settings";

  config = mkIf cfg.enable {
    # Locales
    i18n = {
      defaultLocale = "uk_UA.UTF-8";
      extraLocales = ["ru_RU.UTF-8/UTF-8" "en_GB.UTF-8/UTF-8"];
      extraLocaleSettings = {
        LC_ADDRESS = "ru_RU.UTF-8";
        LC_MEASUREMENT = "ru_RU.UTF-8";
        LC_MESSAGES = "uk_UA.UTF-8";
        LC_MONETARY = "ru_RU.UTF-8";
        LC_NAME = "ru_RU.UTF-8";
        LC_NUMERIC = "ru_RU.UTF-8";
        LC_PAPER = "ru_RU.UTF-8";
        LC_TELEPHONE = "ru_RU.UTF-8";
        # LC_TIME = "en_GB.UTF-8";
        LC_TIME = "uk_UA.UTF-8";
      };
    };

    time.timeZone = mkDefault "Asia/Yekaterinburg";

    services = {
      # File pickers, trash, mount in file manager
      # Also enables udisks2, which is storage daemon for udiskie
      gvfs.enable = true;
    };

    programs = {
      dconf.enable = true; # Required for GTK apps
      fish.enable = true; # Always use Fish
      nix-ld.enable = true; # Run unpatched dynamically linked programs on NixOS
    };

    gtk.iconCache.enable = true;

    systemd = {
      services.networkManager-wait-online.enable = false;
      settings.Manager.DefaultTimeoutStopSec = "10s";
    };
  };
}
