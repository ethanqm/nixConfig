# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ lib, config, pkgs, inputs, unstable, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      #./hardware-configuration.nix
      inputs.home-manager.nixosModules.default
    ];

# Bootloader.
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;

#networking.hostName = "lapnix"; # Define your hostname.
# networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

# Configure network proxy if necessary
# networking.proxy.default = "http://user:password@proxy:port/";
# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

# Open ports in the firewall.
# networking.firewall.allowedTCPPorts = [ ... ];
# networking.firewall.allowedUDPPorts = [ ... ];
# Or disable the firewall altogether.
# networking.firewall.enable = false;

# Enable networking
        networking.networkmanager.enable = true;
        #networking.networkmanager.dns = "none";
        networking.nameservers = [
            # Cloudflare DNS
            "1.1.1.1"
            "1.0.0.1"
            "2606:4700:4700::1111"
            "2606:4700:4700::1001"
        ];
        services.avahi = {
          enable = true;
          openFirewall = true;
        };

# Set your time zone.
        time.timeZone = "Australia/Melbourne";

# Select internationalisation properties.
        i18n.defaultLocale = "en_AU.UTF-8";

        i18n.extraLocaleSettings = {
          LC_ADDRESS = "en_AU.UTF-8";
          LC_IDENTIFICATION = "en_AU.UTF-8";
          LC_MEASUREMENT = "en_AU.UTF-8";
          LC_MONETARY = "en_AU.UTF-8";
          LC_NAME = "en_AU.UTF-8";
          LC_NUMERIC = "en_AU.UTF-8";
          LC_PAPER = "en_AU.UTF-8";
          LC_TELEPHONE = "en_AU.UTF-8";
          LC_TIME = "en_AU.UTF-8";
        };

# Enable the X11 windowing system.
        services.xserver.enable = true;

# Enable the XFCE Desktop Environment.
        #services.xserver.displayManager.lightdm.enable = true; # brokey? 2026-11-28
#        services.xserver.desktopManager.xfce.enable = true;

# Enable KDE
services.displayManager.sddm.enable = true;
        services.desktopManager.plasma6 = {
          enable = true;
          enableQt5Integration = true;
        };
        environment.plasma6.excludePackages = with pkgs.kdePackages; [
          baloo # slow :(
              baloo-widgets
        ];

# Configure keymap in X11
        services.xserver.xkb = {
        layout = "us";
        variant = "";
        };

# Enable CUPS to print documents.
        services.printing.enable = true;

# Enable sound with pipewire.
        services.pulseaudio.enable = false;
        security.rtkit.enable = true;
        services.pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
  # If you want to use JACK applications, uncomment this
  #jack.enable = true;
          extraConfig = {
            # chromium apps reset mic vol to ~25% without permission
            #TODO this generates wrong, buncha quotes and colons
            pipewire-pulse."99-chromium-mic-vol-fix" = {
              "pulse.rules" = [
                {
                  matches = [ 
                    { "application.name" = "~Microsoft.*"; }
                    { "application.name" = "~Chromium.*"; }
                    { "application.process.binary" = "Discord"; }
                  ];
                  actions = { quirks = [ "block-source-volume" ]; };
                }
              ];
            };
          };

  
  # use the example session manager (no others are packaged yet so this is enabled by default,
  # no need to redefine it in your config for now)
  #media-session.enable = true;
        };

# Enable touchpad support (enabled default in most desktopManager).
# services.xserver.libinput.enable = true;

# Define a user account. Don't forget to set a password with ‘passwd’.
        users.users.user = {
          isNormalUser = true;
          description = "user";
          extraGroups = [
            "networkmanager"
              "wheel"
              "boinc"
              "i2c" # brightness control
              "video"
              "audio"
              "render"
          ];
#packages = with pkgs; [
#];
        };

        home-manager = {
          extraSpecialArgs = { inherit inputs; };
          backupCommand = "${pkgs.trash-cli}/bin/trash"; #fuck it
          users = {
            "user" = import ../home.nix;
          };
        };

# Install firefox.
        programs.firefox = {
          enable = true;
# look more into this bc gtk file picker won't
# allow typing file path
# https://nixos.wiki/wiki/Firefox
#preferences = {
#  "widget.use-xdg-desktop-portal.file-picker" = 1;
#};
        };

# Allow unfree packages
        nixpkgs.config.allowUnfree = true;

# List packages installed in system profile. To search, run:
# $ nix search wget
        environment.systemPackages = (with pkgs; [

            #just run
            appimage-run

# media
            vlc mpv 
            pear-desktop # youtube-music changed name for TM reasons
            
            # ancient electron version
            #hakuneko # dl + read: manga + comic

            kiwix kiwix-tools # ZIM files - offline web browsing

# editing
            audacity
            krita
            gimp
            #inkscape # slow build
            davinci-resolve # todo: https://nixos.wiki/wiki/DaVinci_Resolve
            blender
            ghidra-bin imhex
            #calibre # epub - added AI book covers >:(
            # insecure version of firefox - #TODO
            #zotero # citations
            obsidian # note taking/viewing
            #logseq #foss obsidian # EOL electron 2026-06-12

#compute
            boinc
            godot

            # stylix brokey? 2026-11-28 20:55:49
            regreet # fixy?
            ])
#            ++
#            (with unstable; [ 
#            ])
            ;

        environment.pathsToLink = [ "/share/bash-completion" ];
        environment.sessionVariables = {
          EDITOR = "nvim";
          BROWSER = "librewolf";
          FILE_BROWSER = "dolphin";
          MENU = "wofi --show drun";
          TERM = "kitty";
        };

        nix.extraOptions = ''
          keep-outputs = true
          keep-derivations = true
          ''; # don't gc build components

#home-manager standalone
          nix.settings.allowed-users = [ "user" ];
        nix.settings.experimental-features = [
          "nix-command"
            "flakes"
            "pipe-operators"
        ];

        services.mullvad-vpn = {
          enable = true;
	        gui.enable = true;
        };
        programs.hyprland = {
          enable = true;
          xwayland.enable = true;
        };

        fonts.packages = with pkgs; [
          nerd-fonts.fira-code
            nerd-fonts.droid-sans-mono
            nerd-fonts.noto
            nerd-fonts.hack
            nerd-fonts.ubuntu
            nerd-fonts.inconsolata
            nerd-fonts.bigblue-terminal
            nerd-fonts.iosevka-term-slab
            nerd-fonts.zed-mono
        ];


        hardware = {
          graphics = {
            enable = true;
          };
        };

        programs.kdeconnect.enable = true;
        programs.nix-ld.enable = true;
  
        
        # fixed ?? omg
        systemd.user.services.tmux = {
          enable = true;
        };


# Some programs need SUID wrappers, can be configured further or are
# started in user sessions.
# programs.mtr.enable = true;
# programs.gnupg.agent = {
#   enable = true;
#   enableSSHSupport = true;
# };

# List services that you want to enable:

# Enable the OpenSSH daemon.
        services.openssh.enable = true;
        programs.ssh.startAgent = true;
        # 2026-03-09 15:20:39
        # i have gnome??
        services.gnome.gcr-ssh-agent.enable = false;

# compute boinc
        services.boinc = {
          enable = true;
        };

# XDG stuff
        environment.sessionVariables.XDG_DESKTOP_PORTAL_DIR="/run/current-system/sw/share/xdg-desktop-portal/portals";
        environment.sessionVariables.GTK_USE_PORTAL=1;

        
# This value determines the NixOS release from which the default
# settings for stateful data, like file locations and database versions
# on your system were taken. It‘s perfectly fine and recommended to leave
# this value at the release version of the first install of this system.
# Before changing this value read the documentation for this option
# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
        system.stateVersion = "25.05"; # Did you read the comment?

}
