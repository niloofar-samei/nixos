{ config, pkgs, lib, ... }:

{
#  nixpkgs.config.allowUnfree = true;
  
  home = {
    username = "niloofar";
    homeDirectory = "/home/niloofar";
    #stateVersion = "24.11";
    #stateVersion =  "25.11";
    stateVersion =   "26.05";

    sessionVariables = {                                                                                        
      http_proxy = "http://127.0.0.1:7890";
      https_proxy = "http://127.0.0.1:7890";
      ALL_PROXY = "socks5://127.0.0.1:7890";                                                                         };  

    packages = with pkgs; [

      blender
      ## utils
      #krita
      openssl
      #amnezia-vpn
      ack
      aria2
      btop
      cliphist
      cmatrix
      file
      htop
      # xorg.xhost
      xhost
      # hiddify-app
      nix-tree
      nodejs_22
      npm-check
      sshfs
      prisma
      #thefuck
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

      ## desktop
      hyprland
      hyprlock
      hyprpaper
      hyprshot
      networkmanagerapplet
      # rofi-wayland
      rofi
      wl-clipboard

      ## gui
      kdePackages.ark
      #blender
      darktable
      kdePackages.dolphin
      #gimp
      # graphite-kde-theme
      #inkscape
      libreoffice
      kdePackages.filelight
      kdePackages.konsole
      # kdePackages.qt5ct
      # kdePackages.qt5ct
      lxappearance
      # obs-studio
      pavucontrol
      # pcmanfm
      # jetbrains.pycharm-community-src
      steam
      sublime4
      ###vscode
      telegram-desktop
      terminator
      # vlc
      zafiro-icons

      ## browsers
      firefox
      # librewolf

      ## code
      #clang-tools
      #clojure
      #clojure-lsp
      git
      #leiningen
      #libpqxx
      #php
      #php83Packages.composer
      #postgresql
      #rustc
      #cargo
      vim
      #virtualenv
      #nodejs_22
      #yarn
      #typescript
      # react-static
    ];
  };

  programs.home-manager.enable = true;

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

  #programs.emacs = {
  #  enable = true;
  #  extraPackages = epkgs: [
  #    epkgs.nix-mode
  #    epkgs.magit
  #  ];
  #};

  programs.fg42 = {
    enable = true;
    extraModules = [
      {
        fg42.fonts = [pkgs.udev-gothic-nf];
        fg42.font = {name = "jetBrainsMono Nerd Font"; size = 11;};
      }
    ];
  };

  programs.waybar = {
    enable = true;
    settings = import ./waybar/config.nix;
    style = builtins.readFile ./waybar/style.css;
  };

  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 1800;
    enableSshSupport = true;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";
    settings = lib.mkForce (import ./hypr/hyprland.nix);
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
