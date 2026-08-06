{ config, pkgs, inputs, lib, ... }:

{
  imports =
    [
      ./hardware-configuration.nix

      # System & Desktop
      ../../modules/system/default.nix
      ../../modules/plasma/default.nix

      # Apps
      ../../modules/apps/godot.nix
      ../../modules/apps/bitwig.nix
      ../../modules/apps/art-tools.nix
      ../../modules/apps/coding.nix
      ../../modules/apps/gaming.nix
      ../../modules/apps/soundboard.nix

      # Home Manager
      ../../modules/home/default.nix
    ];
	nixpkgs.overlays = [
  (final: prev: {
    openldap = prev.openldap.overrideAttrs (oldAttrs: {
      doCheck = false;
    });
  })
];
  # Host Specific Hardware
  services.xserver.videoDrivers = [ "nvidia" ];
  #services.xserver.videoDrivers = [ "noveau" ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  hardware.graphics.enable = true;

  programs.zsh.enable = true;

  # Host Specific Users
  users.users.soma = {
    isNormalUser = true;
    description = "Gál Soma Donát";
    extraGroups = [ "networkmanager" "wheel" "audio" "video" "input"  "libvirtd" "kvm" "render"];
    shell = pkgs.zsh; # Enable zsh
  };

  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
  '';
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Fonts
  fonts.packages = with pkgs; [
    cascadia-code
    fantasque-sans-mono
  ];

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = true;
  };
  
  swapDevices = [ {
  device = "/var/lib/swapfile";
  size = 8192; # Creates an 8GB swapfile
} ];
  
  services.tailscale.enable = true;
  
  programs.nix-ld.enable = true;
  
  programs.dconf.enable = true;
virtualisation.libvirtd = {
  enable = true;
  qemu = {
    package = pkgs.qemu_kvm;
    runAsRoot = true; # Keep this true so the overrides apply correctly
    verbatimConfig = ''
      namespaces = []
      user = "soma"
      group = "libvirtd"
      seccomp_sandbox = 0
      cgroup_device_acl = [
          "/dev/null", "/dev/full", "/dev/zero",
          "/dev/random", "/dev/urandom",
          "/dev/ptmx", "/dev/kvm", "/dev/kqemu",
          "/dev/rtc","/dev/hpet",
          "/dev/dri/renderD128",
          "/dev/dri/card0"
      ]
    '';
  };
};

  # Add the specific libraries your native VSTs are asking for
  programs.nix-ld.libraries = with pkgs; [
  fontconfig

  # You may find you need to add other common GUI libraries later, such as:
  freetype
  alsa-lib
  libglvnd
  # xorg.libX11
  glib
  # gtk3
];
  
  environment.sessionVariables = {
  NIXOS_OZONE_WL = "1";
  };

  # Firewall exceptions
  networking.firewall.checkReversePath = "loose";
  
  networking.firewall.allowedTCPPorts = [ 17017 53317 22 ];
  networking.firewall.allowedUDPPorts = [ 17017 53317 41641 ];
}
