{
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.desktop.mimeApps.user;
in {
  options.modules.desktop.mimeApps.user.enable = mkEnableOption "MIME type associations";

  config = mkIf cfg.enable {
    xdg.mimeApps = {
      enable = true;

      defaultApplications = {
        # Web and browsing
        "text/html" = ["librewolf.desktop"];
        "application/xhtml+xml" = ["librewolf.desktop"];
        "x-scheme-handler/http" = ["librewolf.desktop"];
        "x-scheme-handler/https" = ["librewolf.desktop"];
        "x-scheme-handler/chrome" = ["librewolf.desktop"];
        "x-scheme-handler/about" = ["librewolf.desktop"];
        "x-scheme-handler/unknown" = ["librewolf.desktop"];

        # Files
        "inode/directory" = ["nemo.desktop"];
        "application/x-gnome-saved-search" = ["nemo.desktop"];

        # Archives
        "application/zip" = ["org.gnome.FileRoller.desktop"];
        "application/x-zip-compressed" = ["org.gnome.FileRoller.desktop"];
        "application/x-7z-compressed" = ["org.gnome.FileRoller.desktop"];
        "application/vnd.rar" = ["org.gnome.FileRoller.desktop"];
        "application/x-rar" = ["org.gnome.FileRoller.desktop"];
        "application/x-tar" = ["org.gnome.FileRoller.desktop"];
        "application/gzip" = ["org.gnome.FileRoller.desktop"];
        "application/x-gzip" = ["org.gnome.FileRoller.desktop"];
        "application/bzip2" = ["org.gnome.FileRoller.desktop"];
        "application/x-bzip" = ["org.gnome.FileRoller.desktop"];
        "application/x-xz" = ["org.gnome.FileRoller.desktop"];

        # Documents
        "application/pdf" = ["draw.desktop"];

        # Images
        "image/apng" = ["org.gnome.Loupe.desktop"];
        "image/bmp" = ["org.gnome.Loupe.desktop"];
        "image/gif" = ["org.gnome.Loupe.desktop"];
        "image/jpeg" = ["org.gnome.Loupe.desktop"];
        "image/png" = ["org.gnome.Loupe.desktop"];
        "image/tiff" = ["org.gnome.Loupe.desktop"];
        "image/webp" = ["org.gnome.Loupe.desktop"];
        "image/avif" = ["org.gnome.Loupe.desktop"];
        "image/heic" = ["org.gnome.Loupe.desktop"];
        "image/jxl" = ["org.gnome.Loupe.desktop"];
        "image/svg+xml" = ["org.gnome.Loupe.desktop"];

        # Videos
        "video/mp4" = ["org.gnome.Showtime.desktop"];
        "video/mpeg" = ["org.gnome.Showtime.desktop"];
        "video/ogg" = ["org.gnome.Showtime.desktop"];
        "video/quicktime" = ["org.gnome.Showtime.desktop"];
        "video/webm" = ["org.gnome.Showtime.desktop"];
        "video/x-avi" = ["org.gnome.Showtime.desktop"];
        "video/x-flv" = ["org.gnome.Showtime.desktop"];
        "video/x-m4v" = ["org.gnome.Showtime.desktop"];
        "video/x-matroska" = ["org.gnome.Showtime.desktop"];
        "video/x-msvideo" = ["org.gnome.Showtime.desktop"];
        "video/x-ms-wmv" = ["org.gnome.Showtime.desktop"];

        # Social
        "x-scheme-handler/discord" = ["vesktop.desktop"];
        "x-scheme-handler/tg" = ["org.telegram.desktop.desktop"];
        "x-scheme-handler/tonsite" = ["org.telegram.desktop.desktop"];

        # Gaming
        "application/x-osu-beatmap" = ["osu!.desktop"];
        "application/x-osu-beatmap-archive" = ["osu!.desktop"];
        "application/x-osu-skin" = ["osu!.desktop"];
        "application/x-osu-skin-archive" = ["osu!.desktop"];
        "x-scheme-handler/osu" = ["osu!.desktop"];
      };
    };
  };
}
