# repinek's NixOS dotfiles

Declarative [NixOS](https://nixos.org) configuration with Home Manager for daily personal use.

> Some NixOS dotfiles I've come across seem to be missing basic things you'd expect from a **daily-use computer**.  
> Like, are you really using just a WM, Vim, Git, and a browser? What about an office suite, a video player, a file explorer or literally anything else?
>
> This configuration is my attempt at building a **complete, practical NixOS desktop** setup for _my everyday use_ with the applications and little conveniences I need every day, not just a minimal environment for writing code. I mostly use **open-source software**.  
> 
> I care a lot about the little things that make a desktop comfortable for me.
> 
> I use Nix to keep my setup _reproducible_, but I'm fine with configuring some things manually when Home Manager doesn't support them or when doing it declaratively is too much of a hassle. Those manual settings are documented alongside the configration.
>
> I use AI for questions and guidance while working on these dotfiles. I usually try to write everything myself, unless it's like a random script. If file is vibecoded, I will say so in the comments.
>
> Unfortunately for you, I don't currently publish explanations of why I chose particular software, what my workflow looks like, or why I've configured things a certain way. You might find explanations in comments for some settings, but not too often.

##### Contents

- [Screenshots](#screenshots)
- [Features](#features)
- [Structure](#structure)
- [Usage](#usage)
- [TODO](#todo)
- [License](#license)
- [Credits](#credits)

## Screenshots

<img src="assets/screenshots/screenshot_1.png" width="700" alt="Rose Pine theme, Noctalia Shell + Control Center, Hyprland, Alacritty terminal with fastfetch">
<img src="assets/screenshots/screenshot_2.png" width="700" alt="Rose Pine theme, Noctalia Shell, Hyprland, Zed">
<img src="assets/screenshots/screenshot_3.png" width="700" alt="Creamy Forest Theme, Noctalia Shell, Hyprland, LibreWolf browser">
<img src="assets/screenshots/screenshot_4.png" width="700" alt="Rosey AMOLED Theme, Noctalia Shell, Hyprland, Nemo file manager">

## Features

- Everyday applications for files, documents, media, creative work and communication
- Fully configured desktop experience with Niri / Hyprland and Noctalia Shell
- Theme management with Noctalia Shell for wallpapers, GTK, Qt5/6, KColorScheme, btop, Alacritty, Fastfetch, Hyprland, VSCodium, Obsidian, Vesktop, LibreWolf, and OBS Studio
- Useful [aliases](modules/shell/fish/fish-aliases.nix) in the shell
- Ergonomic keybindings in [Niri](modules/desktop/niri/config.kdl) / [Hyprland](modules/desktop/hypr/hyprland/keybinds.lua)
- Declarative configs for a lot of apps, including [LibreWolf](modules/programs/browsers/librewolf/user.nix), [VSCodium](modules/editors/vscodium/user.nix), [Obsidian](modules/editors/obsidian/user.nix), [Zed](modules/editors/zed/user.nix), Anki, Nemo, etc.
- Daily incremental [Btrfs backups](services/backup/) with seven-day retention

#### Architecture things

- Flake-based, mostly modular system
- Supports multiple hosts and users (not sure if I need multiple users for now tho)
- Secret management with [sops-nix](https://github.com/Mic92/sops-nix)
- My own [packages](pkgs/)

## Structure

> I don't strictly separate personal settings from the regular modules, so for now you may find them in either place.
>
> I'm not sure I need multi-user support, so I might simplify this to a single-user configuration later.

`home.nix` files contain Home Manager configuration 
`system.nix` files contain NixOS configuration

```
nixos-dotfiles
├── assets                  # Static assets: screenshots, wallpapers, etc.
├── hosts                   # per-host configuration
│   └── desktop
│       ├── settings        # Host-specific settings
│       ├── home.nix        # Home Manager configuration for this host
│       ├── system.nix      # NixOS configuration for this host
│       └── hardware-configuration.nix
├── lib                     # Helpers
│   └── mk-nixos.nix
├── modules                 # Reusable system and user modules
│   ├── cli
│   ├── core
│   │   ├── base-packages   # Base system packages
│   │   ├── btrfs-tools
│   │   ├── development
│   │   ├── fonts
│   │   ├── nix
│   │   ├── security
│   │   └── system
│   ├── desktop
│   │   ├── hypr            # hypr ecosystem
│   │   │   └── hyprland
│   │   ├── ly
│   │   ├── mime-apps
│   │   ├── niri
│   │   ├── noctalia
│   │   └── theme
│   ├── editors
│   ├── gaming 
│   ├── hardware
│   │   ├── audio
│   │   └── nvidia
│   ├── programs
│   │   ├── browsers 
│   │   ├── media 
│   │   └── messengers 
│   └── shell
│       └── fish
├── pkgs                    # Custom packages (Standalone flake)
│   ├── google-sans
│   ├── ida-pro
│   ├── ida-pro-mcp
│   ├── il2cpp-inspector-redux
│   ├── flake.nix
│   └── README.md
├── services                # Reusable services
├── users                   # per-user configuration
│   └── repinek
│       ├── settings        # User-specific settings
│       ├── home.nix        # Home Manager configuration for this user
│       └── system.nix      # NixOS configuration for this user
└── flake.nix
```

## Usage

> [!WARNING]  
> This is my personal configuration, created only for me, for my personal hardware and workflow.  
> **DO NOT COPY & PASTE IT BLINDLY**  
> Use it only as a **reference** to build and configure your own config.

If you know what you are doing and just want to look around:

```bash
git clone https://github.com/repinek/nixos-dotfiles.git
cd nixos-dotfiles
```

## TODO

Not needed right now, just ideas for when I have free time

- [ ] Do something with Obsidian (I don't like it after native apps, maybe switch it to something like NeoVim with plugins or Zed)
- [ ] proxypin, httptoolkit, reqable* (or anything else for traffic capturing)

There are also several `FIXME` and `TODO` comments.

## License

This project is licensed under the **MIT License**.  
See the [LICENSE](LICENSE) file for details.

## Credits

- [datsfilipe dotfiles](https://github.com/datsfilipe/dotfiles) - The architecture is heavily inspired by these dotfiles
- [Ruject nixos-infra](https://git.ruject.fun/RuJect/nixos-infra) - Some modules and architectural ideas were adapted from this project
