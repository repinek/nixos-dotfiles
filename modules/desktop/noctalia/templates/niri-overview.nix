{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.modules.desktop.noctalia.user.enable {
    programs.noctalia.settings.theme.templates.user.niri_overview = {
      input_path = "templates/noctalia_overview.kdl";
      output_path = "${config.xdg.configHome}/niri/noctalia_overview.kdl";
    };

    xdg.configFile."noctalia/templates/noctalia_overview.kdl".source =
      ../../niri/noctalia_overview.kdl;
  };
}
