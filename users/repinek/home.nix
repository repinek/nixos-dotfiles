{...}: {
  imports = [
    # These modules contain user-specific settings
    # For example, Git signing and identity
    # If the corresponding module is not enabled, no settings are generated
    # This is similar to lazy initialization
    ./settings/anki/user.nix
    ./settings/codex/user.nix
    ./settings/git/user.nix
    ./settings/obsidian/user.nix
    ./settings/sops/user.nix # sops has no corresponding module, so its settings are always generated

    ../../modules/core/base-packages/user.nix

    ../../modules/cli/btop/user.nix
    ../../modules/cli/fastfetch/user.nix
    ../../modules/cli/gh/user.nix
    ../../modules/cli/git/user.nix
    ../../modules/cli/ssh/user.nix
    ../../modules/cli/yazi/user.nix
    ../../modules/cli/zellij/user.nix

    ../../modules/editors/agents/codex/user.nix
    ../../modules/editors/neovim/user.nix
    ../../modules/editors/vim/user.nix

    ../../modules/shell/fish/user.nix
  ];

  modules.core = {
    basePackages.user.enable = true;
  };

  modules.cli = {
    btop.user.enable = true;
    fastfetch.user.enable = true;
    gh.user.enable = true;
    git.user.enable = true;
    ssh.user.enable = true;
    yazi.user.enable = true;
    zellij.user.enable = true;
  };

  modules.editors = {
    agents = {
      codex.user.enable = true;
    };
    neovim.user.enable = true;
    vim.user.enable = false;
  };

  modules.shell = {
    fish.user.enable = true;
  };

  home.stateVersion = "26.05";
}
