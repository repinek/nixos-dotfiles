{
  config,
  pkgs,
  hostname,
  ...
}: {
  # Was removed (unused modules)
  # LibreTranslate
  imports = [
    ./hardware-configuration.nix

    ../../modules/cli/platform-tools/system.nix

    ../../modules/core/base-packages/system.nix
    ../../modules/core/btrfs-tools/system.nix
    ../../modules/core/development/system.nix
    ../../modules/core/fonts/system.nix
    ../../modules/core/nix/system.nix
    ../../modules/core/security/system.nix
    ../../modules/core/system/system.nix

    ../../modules/desktop/hypr/system.nix
    ../../modules/desktop/ly/system.nix
    ../../modules/desktop/niri/system.nix

    ../../modules/gaming/gamemode/system.nix
    ../../modules/gaming/steam/system.nix

    ../../modules/hardware/audio/system.nix
    ../../modules/hardware/nvidia/system.nix

    ../../modules/programs/localsend/system.nix
    ../../modules/programs/media/loupe/system.nix
    ../../modules/programs/media/showtime/system.nix
    ../../modules/programs/throne/system.nix

    ../../modules/shell/fish/system.nix
    ../../modules/shell/starship/system.nix

    ../../services/backup/system.nix
    ../../services/gnome-keyring/system.nix
    ../../services/nix-gc/system.nix
    ../../services/syncthing/system.nix
  ];

  modules.cli = {
    platform-tools.system.enable = true;
  };

  modules.core = {
    btrfsTools.system.enable = true;
    fonts.system.enable = true;
    development-utils.system.enable = true;
    nix.system.enable = true;
    basePackages.system.enable = true;
    security.system.enable = true;
    system.enable = true;
  };

  modules.desktop = {
    hypr.system.enable = false;
    ly.system = {
      enable = true;
      removeBrightnessKeys = true;
    };
    niri.system.enable = true;
  };

  modules.gaming = {
    gamemode.system.enable = true;
    steam.system.enable = true;
  };

  modules.hardware = {
    pipewire.system = {
      enable = true;
      audioBuffer = 256;
    };
    nvidia.system = {
      enable = true;
      lact.enable = true;
    };
  };

  modules.programs = {
    localsend.system.enable = true;
    media = {
      loupe.system.dbus.enable = true;
      showtime.system.dbus.enable = true;
    };
    throne.system.enable = true;
  };

  modules.shell = {
    fish.system.enable = true;
    starship.system.enable = true;
  };

  nixpkgs.overlays = [
    (_: prev: {
      showtime = prev.showtime.overrideAttrs (old: {
        makeWrapperArgs = (old.makeWrapperArgs or []) ++ ["--set" "GSK_RENDERER" "gl"];
      });
    })
  ];

  services = {
    backup.system.enable = true;
    btrfs.autoScrub = {
      enable = true;
      interval = "monthly"; # Default value
      fileSystems = ["/" "/mnt/Old"];
    };
    gnome-keyring.system.enable = true;
    nixGc.system.enable = true;

    syncthing = {
      system.enable = true;
      overrideDevices = true;
      overrideFolders = true;

      settings = {
        devices.android = {
          id = "24MBTHJ-N23DFEZ-GVAP5FD-5B7ISLU-G4MJSEH-Y3LXWA4-6RWH2AW-3YXJEQM";
          name = "OnePlus 13 (PJZ110)";
        };

        folders.obsidian = {
          id = "obsidian";
          label = "Obsidian Vault";
          path = "~/Personal/Obsidian";
          type = "sendreceive";
          devices = ["android"];
          ignorePerms = true;

          versioning = {
            type = "trashcan";
            params.cleanoutDays = "14";
          };

          ignorePatterns = [
            ".obsidian"
            ".trash"
          ];
        };

        folders.music = {
          id = "music";
          label = "Music";
          path = "~/Media/Music";
          type = "sendonly";
          devices = ["android"];
          ignorePerms = true;
        };

        folders.wallpapers = {
          id = "wallpapers";
          label = "Wallpapers";
          path = "~/Media/Wallpapers";
          type = "sendreceive";
          devices = ["android"];
          ignorePerms = true;
        };
      };
    };

    # HID devices
    udev.extraRules = ''
      # Identified with lsusb from usbutils
      # 352d:2383 Drunkdeer A75 Pro ANSI
      KERNEL=="hidraw*", ATTRS{idVendor}=="352d", ATTRS{idProduct}=="2383", MODE="0660", GROUP="users", TAG+="uaccess"

      # 3554:f5f7 Compx SCYROX V8 Dongle
      KERNEL=="hidraw*", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="f5f7", MODE="0660", GROUP="users", TAG+="uaccess"

      # 3554:f5f6 Compx SCYROX V8
      KERNEL=="hidraw*", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="f5f6", MODE="0660", GROUP="users", TAG+="uaccess"
    '';

    # DNS
    resolved = {
      enable = true;
      settings.Resolve = {
        DNS = "9.9.9.9 149.112.112.112";
        FallbackDNS = "";
        DNSOverTLS = false;
        Domains = "~.";
      };
    };
  };

  # Boot
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    tmp.cleanOnBoot = true; # clear /tmp on every boot

    loader = {
      efi = {
        efiSysMountPoint = "/boot"; # Default value
        canTouchEfiVariables = true; # manage efi boot entries automatically
      };

      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true; # detect other operating systems
      };
    };
  };

  sops = {
    age.keyFile = "${config.users.users.repinek.home}/.config/sops/age/keys.txt";
    secrets."repinek/wireguard/repinek.conf" = {
      sopsFile = ../../secrets/repinek/wireguard/repinek.conf;
      format = "binary";
    };
  };

  # Networking
  networking = {
    hostName = hostname;
    networkmanager.enable = true;
    firewall.checkReversePath = "loose"; # Fixes Throne TUN UDP traffic

    firewall.interfaces.meowrelay.allowedTCPPorts = [10267];
    wg-quick.interfaces.meowrelay = {
      configFile = config.sops.secrets."repinek/wireguard/repinek.conf".path;
      autostart = false;
    };
  };

  system.stateVersion = "26.05";
}
