{ config, pkgs, lib, ... }:

{
  imports =
    [./hardware-configuration.nix];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.settings.extra-experimental-features = [
    "configurable-impure-env"
  ];

  nix.settings.impure-env = [
    "http_proxy=http://127.0.0.1:20171"
    "https_proxy=http://127.0.0.1:20171"
  ];

  # Allow the Nix daemon to access the internet through v2rayA.
  systemd.services.nix-daemon.environment = {
    http_proxy = "http://127.0.0.1:20171";
    https_proxy = "http://127.0.0.1:20171";
    HTTP_PROXY = "http://127.0.0.1:20171";
    HTTPS_PROXY = "http://127.0.0.1:20171";
  };

  # Bootloader.
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  boot.initrd.availableKernelModules = ["i2c_hid" "i2c_hid_acpi" "hid_multitouch"];

  # Early KMS for Intel GPU
  boot.initrd.kernelModules = [ "i915" ];

  # Enable NVIDIA proprietary driver
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;       # helps with suspend/resume
    powerManagement.finegrained = false; # start with false, can try true later
    open = true;                        # use proprietary, not open driver
  };

  # (Optional but recommended: PRIME offloading)
  hardware.nvidia.prime = {
    offload.enable = true;
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
  };



  networking = {
    hostName = "nixos"; # Define your hostname.

    # Enable networking
    networkmanager = {
      enable = true;
      plugins = (with pkgs; [networkmanager-openvpn]);
    };

    nameservers = [ "1.1.1.1" "1.0.0.1" ];
  };

  # Set your time zone.
  time.timeZone = "Europe/London";

  programs = {

    steam.enable = true;
   
    hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
   
      shellInit = "eval \"$(direnv hook zsh)\"";
 
      ohMyZsh = {
        enable = true;
        plugins = [ "git" "lein" "thefuck" ];
        theme = "bira";
      };
    };

    #steam = {
    #  enable = true;
    #  remotePlay.openFirewall = true;
    #  dedicatedServer.openFirewall = true;
    #  localNetworkGameTransfers.openFirewall = true;
    #};
    
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  i18n = {
    # Select internationalisation properties.
    defaultLocale = "en_GB.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "en_GB.UTF-8";
      LC_IDENTIFICATION = "en_GB.UTF-8";
      LC_MEASUREMENT = "en_GB.UTF-8";
      LC_MONETARY = "en_GB.UTF-8";
      LC_NAME = "en_GB.UTF-8";
      LC_NUMERIC = "en_GB.UTF-8";
      LC_PAPER = "en_GB.UTF-8";
      LC_TELEPHONE = "en_GB.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };
  };

  services = {
    v2raya.enable = true;
    v2raya.cliPackage = pkgs.xray;
    # Enable the X11 windowing system.
    xserver.enable = true;

    # Enable the KDE Plasma Desktop Environment.
    displayManager.sddm.enable = true;

    # Configure keymap in X11
    xserver = {
      xkb.layout = "us,ir";
      xkb.variant = "dvorak,";
      xkb.options = "grp:shifts_toggle";
    };

    # Enable CUPS to print documents.
    printing.enable = true;
  
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    udisks2.enable = true;
  
    httpd.enable = true;
    httpd.enablePHP = true;

    httpd.virtualHosts."html" = {
      documentRoot = "/var/www/html";
    };

    mysql.enable = true;
    mysql.package = pkgs.mariadb;

  };

  # Configure console keymap
  console.keyMap = "dvorak";

  # Enable sound with pipewire.
  #sound.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  users = { 
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.niloofar = {
      isNormalUser = true;
      description = "Niloofar";
      extraGroups = [ "networkmanager" "wheel" "dialout"];
      packages = with pkgs; [
        mlocate
        zsh
        zsh-autosuggestions
        zsh-syntax-highlighting
      ];
      shell = pkgs.zsh;
    };
   
    defaultUserShell = pkgs.zsh;
  };

  environment.shells = with pkgs; [zsh];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    gnugrep
    libinput
  ];

  fonts.packages = with pkgs; [
    fira-mono
    font-awesome
    vazirmatn
    #(nerdfonts.override {fonts=["FiraCode" "NerdFontsSymbolsOnly"];})
  ];

  systemd.tmpfiles.rules = [
    "d /var/www/html"
    "f /var/www/html/index.php - - - - <?php phpinfo();"
  ];

  system.stateVersion = "26.05"; # Did you read the comment?

}
