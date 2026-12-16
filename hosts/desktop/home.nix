{pkgs, ...}: {
  # Was removed (unused modules)
  # DiE, jADX, VSCodium, Audacity
  imports = [
    ./settings/nemo/user.nix

    ../../modules/cli/beets/user.nix
    ../../modules/cli/scrcpy/user.nix
    ../../modules/cli/git/user.nix
    ../../modules/cli/gpg/user.nix
    ../../modules/cli/wakatime/user.nix
    ../../modules/cli/zellij/user.nix

    ../../modules/desktop/hypr/user.nix
    ../../modules/desktop/mime-apps/user.nix
    ../../modules/desktop/niri/user.nix
    ../../modules/desktop/noctalia/user.nix
    ../../modules/desktop/theme/user.nix

    ../../modules/editors/nixvim/user.nix
    ../../modules/editors/obsidian/user.nix
    ../../modules/editors/re/ghidra/user.nix
    ../../modules/editors/re/ida-pro/user.nix
    ../../modules/editors/re/il2cpp-inspector-redux/user.nix
    ../../modules/editors/zed/user.nix

    ../../modules/gaming/cemu/user.nix
    ../../modules/gaming/mangohud/user.nix
    ../../modules/gaming/osu-lazer/user.nix
    ../../modules/gaming/prismlauncher/user.nix
    ../../modules/gaming/steamguard-cli/user.nix
    ../../modules/gaming/touhou/user.nix

    ../../modules/programs/alacritty/user.nix
    ../../modules/programs/anki/user.nix
    ../../modules/programs/browsers/librewolf/user.nix
    ../../modules/programs/browsers/ungoogled-chromium/user.nix
    ../../modules/programs/feather/user.nix
    ../../modules/programs/gnome-disk-utility/user.nix
    ../../modules/programs/keepassxc/user.nix
    ../../modules/programs/libreoffice/user.nix
    ../../modules/programs/media/fooyin/user.nix
    ../../modules/programs/media/krita/user.nix
    ../../modules/programs/media/losslesscut/user.nix
    ../../modules/programs/media/loupe/user.nix
    ../../modules/programs/media/obs-studio/user.nix
    ../../modules/programs/media/showtime/user.nix
    ../../modules/programs/messengers/element-desktop/user.nix
    ../../modules/programs/messengers/nheko/user.nix
    ../../modules/programs/messengers/telegram-desktop/user.nix
    ../../modules/programs/messengers/vesktop/user.nix
    ../../modules/programs/nemo/user.nix
    ../../modules/programs/proton-authenticator/user.nix
    ../../modules/programs/qbittorrent/user.nix

    ../../services/gnome-keyring/user.nix
  ];

  modules.cli = {
    beets.user.enable = true;
    git.user.enable = true;
    scrcpy.user.enable = true;
    gpg.user.enable = true;
    wakatime.user.enable = false;
    zellij.user.enable = true;
  };

  modules.desktop = {
    hypr.user = {
      enable = false;
      monitors = [
        {
          output = "DP-3";
          mode = "2560x1440@165.0";
          position = "0x0";
          scale = 1;
        }
      ];
    };

    mimeApps.user.enable = true;
    niri.user.enable = true;
    noctalia.user.enable = true;
    theme.user.enable = true;
  };

  modules.editors = {
    nixvim.user.enable = true;
    obsidian.user.enable = true;
    re = {
      ghidra.user.enable = true;
      ida-pro.user.enable = true;
      il2cpp-inspector-redux.user.enable = true;
    };
    zed.user.enable = true;
  };

  modules.gaming = {
    cemu.user.enable = false;
    mangohud.user.enable = true;
    osu-lazer.user.enable = true;
    prismlauncher.user.enable = false;
    steamguard-cli.user.enable = true;
    touhou.user.enable = true;
  };

  modules.programs = {
    alacritty.user.enable = true;
    anki.user.enable = true;
    browsers = {
      librewolf.user.enable = true;
      ungoogled-chromium.user.enable = true;
    };
    feather.user.enable = false; # broken
    gnome-disk-utility.user.enable = true;
    keepassxc.user.enable = true;
    libreoffice.user.enable = true;
    media = {
      fooyin.user.enable = true;
      krita.user.enable = true;
      losslesscut.user.enable = true;
      loupe.user.enable = true;
      obs-studio.user.enable = true;
      showtime.user.enable = true;
    };
    messengers = {
      element-desktop.user.enable = true;
      nheko.user.enable = true;
      telegram-desktop.user.enable = true;
      vesktop.user.enable = true;
    };
    nemo.user.enable = true;
    proton-authenticator.user.enable = true;
    qbittorrent.user.enable = true;
  };

  services.gnome-keyring.user.enable = true;

  systemd.user.services.mute-fifine = {
    Unit = {
      Description = "Mute the FIFINE microphone at session startup";
      After = ["pipewire-pulse.service" "wireplumber.service"];
      Wants = ["pipewire-pulse.service" "wireplumber.service"];
    };

    Service = {
      Type = "oneshot";
      RemainAfterExit = true;
      TimeoutStartSec = 35;
      ExecStart = pkgs.writeShellScript "mute-fifine" ''
        source_name=alsa_input.usb-3142_fifine_Microphone-00.analog-stereo

        for ((attempt = 0; attempt < 30; attempt++)); do
          if ${pkgs.pulseaudio}/bin/pactl set-source-mute "$source_name" 1; then
            exit 0
          fi
          ${pkgs.coreutils}/bin/sleep 1
        done

        echo "Could not mute the FIFINE microphone within 30 seconds" >&2
        exit 1
      '';
    };

    Install.WantedBy = ["default.target"];
  };
}
