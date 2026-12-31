# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  stable, # 26.11 Packges
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

  ];

  # Bootloader.
  boot = {
    loader.efi.canTouchEfiVariables = true;
    supportedFilesystems = [ "ntfs" ];
    # Grub
    loader.grub.enable = true;
    loader.grub.device = "nodev";
    loader.grub.efiSupport = true;
    loader.grub.useOSProber = true;
    loader.grub.default = 0;
    loader.timeout = 10;
    loader.efi.efiSysMountPoint = "/boot";
    # Use latest kernel.
    kernelPackages = pkgs.linuxPackages_latest;

    kernelParams = [
      "usbcore.autosuspend=-1"
      "mem_sleep_default=s2idle"
    ];
  };

  # Mount Drives
  fileSystems."/mnt/Data" = {
    device = "/dev/disk/by-uuid/7A34B6C534B683A3";
    fsType = "ntfs-3g";

    options = [
      "rw"
      "uid=1000"
      "gid=100"
      "umask=0022"
      "users"
      "exec"
      "nofail"
    ];
  };

  fileSystems."/mnt/Data2" = {
    device = "/dev/disk/by-uuid/FC38680A3867C1EE";
    fsType = "ntfs-3g";

    options = [
      "rw"
      "uid=1000"
      "gid=100"
      "umask=0022"
      "users"
      "exec"
      "nofail"
    ];
  };

  fileSystems."/mnt/Data3" = {
    device = "/dev/disk/by-uuid/FE7673C376737B6B";
    fsType = "ntfs-3g";

    options = [
      "rw"
      "uid=1000"
      "gid=100"
      "umask=0022"
      "users"
      "exec"
      "nofail"
    ];
  };

  # Enables 16Gb Swap
  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024; # 16GB
    }
  ];

  networking.hostName = "Nix-ali-a"; # Define your hostname.

  # Enable networking
  networking = {
    networkmanager = {
      enable = true;
      dns = "none";
    };
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
  };

  # Set your time zone.
  time.timeZone = "Asia/Riyadh";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Garbage Collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  i18n.extraLocaleSettings = {
    LC_ALL = "en_US.UTF-8";
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Hardware

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    i2c.enable = true;

    nvidia = {
      # drivers
      package = config.boot.kernelPackages.nvidiaPackages.stable;

      # Modesetting is required.
      modesetting.enable = true;

      # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
      powerManagement.enable = true;

      # Fine-grained power management. Turns off GPU when not in usen
      powerManagement.finegrained = false; # only useful for laptops

      # Use the NVidia open source kernel module
      open = false;

      # Enable the Nvidia settings menu
      nvidiaSettings = true;
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;

      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };

        Policy = {
          AutoEnable = true;
        };
      };
    };
  };

  # Load nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = [ "nvidia" ];

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      gutenprint
    ];
  };
  services.ipp-usb.enable = true;

  # Enable sound with pipewire. (AUDIO)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    extraConfig.pipewire."92-low-resample" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.allowed-rates" = [
          48000
          44100
        ];
      };
    };
  };

  # Define a user account.
  users.users."ali-a" = {
    isNormalUser = true;
    description = "ali-a";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "i2c"
    ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # Define session variables
  environment.sessionVariables = {
    HOME_MANAGER_CONFIG = "/etc/nixos/home.nix";
    SDL_VIDEO_DRIVER = "wayland";
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "~/.steam/root/compatibilitytools.d";
    EDITOR = "alacritty";
    MANGOHUD = 1;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable zsh
  programs.zsh.enable = true;

  # Install firefox.
  programs.firefox.enable = true;

  #Install CraftApps
  programs.craftapps = {
    enable = true;
    apps.photocraft.enable = true;
    apps.vectorcraft.enable = true;
    apps.pdfcraft.enable = true;
  };

  # Install steam
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamemode.enable = true;

  # List packages installed in system profile. (PROGRAMS)
  environment.systemPackages = with pkgs; [
    vscode
    home-manager
    btop
    btop-cuda
    wget
    prismlauncher
    git
    systemd
    ddcutil
    ddcui
    xorg-server
    gamescope
    deepcool-digital-linux
    xournalpp
    nodejs
    nvibrant
    xkbcomp
    cargo
    fd
    zoxide
    ack
    nmap
    maven
    telegram-desktop
    lua
    zed-editor
    nix-ld
    hunspell
    unzip
    lsd
    xxd
    go
    gcc
    swift
    wireshark
    wireshark-cli
    incus
    protontricks
    protonup-ng
    protonup-qt
    gh
    pandoc
    bat
    sherlock
    thunderbird
    uv
    wofi
    audacity_3
    libreoffice
    alacritty
    mpv
    libimobiledevice
    openrgb
    stable.discord
    ntfs3g
    checkra1n
    davinci-resolve
    vpkedit
    vicinae
    yazi
    mangohud
    codex
    qpwgraph
    traceroute
    goodvibes
    ntfs3g
    solitaire-tui
    nixfmt
    zoom-us
    ghostscript
    sqlite
    libnotify
    ncdu
    steamcmd

    #python
    (python3.withPackages (
      ps: with ps; [
        #python packages
        pygame
        discordpy
        (opencv4.override { enableGtk3 = true; })
        #opencv4
        matplotlib
        numpy
        pillow
        jupytext
        debugpy
        ipykernel
        pip
        notebook
        jupyter
        scikit-image
        pandas
        pytest
        isort
        torch
        scipy
      ]
    ))

    #java
    intellij-idea
    gradle
    jdt-language-server
    jdk
    jdk8
    jdk11
    jdk17
  ];

  # nix-ld
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    libx11
    libxext
    libxxf86vm
    libxtst
    libglvnd
    gtk3
    glib
  ];

  # Experimental
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # List services that you want to enable:
  services = {
    flatpak.enable = true;
    usbmuxd.enable = true;
    orca.enable = false; # causes unstability problems in firefox.
    hardware = {
      deepcool-digital-linux.enable = true;
      openrgb.enable = true;
    };
  };

  system.stateVersion = "27.05";
}
