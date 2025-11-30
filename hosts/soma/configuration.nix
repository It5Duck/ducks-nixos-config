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

      # Home Manager
      ../../modules/home/default.nix
    ];

  # Host Specific Hardware
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = true; # As per your new config preference
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  programs.zsh.enable = true;

  # Host Specific Users
  users.users.soma = {
    isNormalUser = true;
    description = "Gál Soma Donát";
    extraGroups = [ "networkmanager" "wheel" "audio" "video" "input" ];
    shell = pkgs.zsh; # Enable Zsh for user
  };

  # Fonts
  fonts.packages = with pkgs; [
    cascadia-code
    fantasque-sans-mono
  ];

  # Firewall exceptions
  networking.firewall.allowedTCPPorts = [ 17017 ];
  networking.firewall.allowedUDPPorts = [ 17017 ];
}
