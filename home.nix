{ config, pkgs, lib, fg42, ... }:

{
  
  home = {
    username = "niloofar";
    homeDirectory = "/home/niloofar";
    stateVersion = "26.05";

    sessionVariables = {                                                                                        
      http_proxy = "http://127.0.0.1:7890";
      https_proxy = "http://127.0.0.1:7890";
      ALL_PROXY = "socks5://127.0.0.1:7890";                                                                         };  

    packages = with pkgs; [

      #blender
      openssl
      python3
      ack
      aria2
      #btop
      cliphist
      file
      htop
      xhost
      nix-tree
      nodejs_22
      npm-check
      sshfs
      prisma
      tldr
      tmux
      traceroute
      tree
      udiskie
      udisks
      unzip
      v2raya
      wget
      whois
      zip
      curl

      # desktop
      hyprland
      hyprlock
      hyprpaper
      hyprshot
      networkmanagerapplet
      rofi
      wl-clipboard

      # gui
      kdePackages.ark
      darktable
      kdePackages.dolphin
      #gimp
      #inkscape
      #libreoffice
      kdePackages.filelight
      kdePackages.konsole
      lxappearance
      #obs-studio
      pavucontrol
      #pcmanfm
      #jetbrains.pycharm-community-src
      #steam
      #sublime4
      telegram-desktop
      terminator
      #vlc
      zafiro-icons

      # browsers
      firefox
      #librewolf

      # code
      #clang-tools
      #clojure
      #clojure-lsp
      #fg42.outputs.packages.x86_64-linux.default
      git
      #leiningen
      #libpqxx
      #php
      #php83Packages.composer
      vim
      #virtualenv

      pkgs.font-awesome
    ];
  };

  programs.home-manager.enable = true;

  programs.fg42 = {
    enable = true;

    extraModules = [
      {
        fg42.emacs = pkgs.emacs-pgtk;
        fg42.fonts = [
          pkgs.udev-gothic-nf
        ];

        fg42.font = {
          name = "JetBrainsMono Nerd Font";
          size = 11;
        };
      }
    ];
  };

  programs.tmux = {
      enable = true;
      terminal = "tmux-256color";
      historyLimit = 100000;
      keyMode = "emacs";
      baseIndex = 1;
      plugins = (with pkgs.tmuxPlugins; [
        {
          plugin = jump;
        }
        {
          plugin = tmux-thumbs;
          extraConfig = ''
            set -g @thumbs-key t
            set -g @thumbs-unique enabled
            set -g @thumbs-command 'echo -n {} | wl-copy'
          '';
        }
        {
          plugin = nord;
          extraConfig = ''
            set -g @plugin "arcticicestudio/nord-tmux"
          '';
        }
      ]);
      extraConfig = ''
        bind  c  new-window      -c "#{pane_current_path}"
        bind  %  split-window -h -c "#{pane_current_path}"
        bind '"' split-window -v -c "#{pane_current_path}"
        set -g renumber-windows on
      '';
    };

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;

    extraPackages = epkgs: [
      epkgs.nix-mode
      epkgs.magit
      epkgs.base16-theme
      epkgs.f
    ];
  };

  programs.waybar = {
    enable = true;
    settings = import ./waybar/config.nix;
    style = builtins.readFile ./waybar/style.css;
  };

  services.swaync = {
    enable = true;

    settings = {
      "notification-visibility" = {
        telegram = {
          state = "muted";
          "desktop-entry" = "^org\\.telegram\\.desktop$";
        };
      };

    };
  };

  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 1800;
    enableSshSupport = true;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    extraConfig = builtins.readFile ./hypr/hyprland.lua;
    #settings = lib.mkForce (import ./hypr/hyprland.nix);
    package = pkgs.hyprland;
    xwayland.enable = true;

    systemd.enable = true;
  };

  programs.hyprlock = {
    enable = true;
    settings = import ./hypr/hyprlock.nix;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

}
