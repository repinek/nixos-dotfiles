{
  config,
  lib,
  ...
}: let
in {
  config = lib.mkIf config.modules.editors.obsidian.user.enable {
    programs.obsidian.vaults."Personal/Obsidian".settings = {};
  };
}
