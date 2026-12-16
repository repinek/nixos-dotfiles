{
  pkgs,
  lib,
  config,
  ...
}:
with lib; let
  cfg = config.modules.editors.re.ida-pro.user;
  mkHiddenDesktopFile = import ../../../../lib/mk-hidden-desktop-file.nix;
in {
  options.modules.editors.re.ida-pro.user.enable = mkEnableOption "IDA Pro disassembler and debugger";

  config = mkIf cfg.enable {
    # TODO describe settings
    home.packages = [pkgs.ida-pro];

    xdg.dataFile = mkHiddenDesktopFile "com.hex_rays.HVUI.pro._9_2.desktop" "IDA Pro 9.2 HVUI";

    # ida-pro-mcp plugin
    home.file.".idapro/plugins/ida_mcp.py".source = "${pkgs.ida-pro-mcp}/lib/ida-pro-mcp/ida_mcp.py";
    home.file.".idapro/plugins/ida_mcp".source = "${pkgs.ida-pro-mcp}/lib/ida-pro-mcp/ida_mcp";

    # IDA cannot find Python, so point it here
    home.activation.ida-python = lib.hm.dag.entryAfter ["writeBoundary"] ''
      run ${pkgs.ida-pro}/opt/ida-pro-${pkgs.ida-pro.version}/idapyswitch \
        --force-path ${pkgs.python314}/lib/libpython3.14.so
    '';
  };
}
