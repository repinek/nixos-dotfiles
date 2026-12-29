{
  pkgs,
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.core.fonts.system;
in {
  options.modules.core.fonts.system.enable = mkEnableOption "Fonts";

  config = mkIf cfg.enable {
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      # iosevka broken

      inter
      roboto
      plus-jakarta-sans
      (pkgs.google-fonts.override {
        fonts = ["Google Sans"];
      })

      corefonts # Microsoft Core Fonts (unfree)

      noto-fonts

      source-serif-pro
    ];
  };
}
