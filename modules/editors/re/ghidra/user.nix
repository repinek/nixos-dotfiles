{
  lib,
  config,
  pkgs,
  ...
}: with lib;
let
  cfg = config.modules.editors.re.ghidra.user;
in {
  options.modules.editors.re.ghidra.user.enable = mkEnableOption "ghidra";

  config = mkIf cfg.enable {
    # For now it's user file, because I didn't enable gdbinit python modules
    # TODO: describe settings ig
    home.packages = [ pkgs.ghidra-bin ];
  };
}
