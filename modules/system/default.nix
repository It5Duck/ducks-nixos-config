# /nixos-config/modules/system/default.nix
{ config, pkgs, ... }:
let
  vars = import ../../vars.nix;
in
{
  # Bootloader (hardware config handles mount point)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [ "libata.force=noncq" ];

  nixpkgs.config.allowUnfree = true;
  time.timeZone = vars.timeZone;

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "hu_HU.UTF-8";
    LC_IDENTIFICATION = "hu_HU.UTF-8";
    LC_MEASUREMENT = "hu_HU.UTF-8";
    LC_MONETARY = "hu_HU.UTF-8";
    LC_NAME = "hu_HU.UTF-8";
    LC_NUMERIC = "hu_HU.UTF-8";
    LC_PAPER = "hu_HU.UTF-8";
    LC_TELEPHONE = "hu_HU.UTF-8";
    LC_TIME = "hu_HU.UTF-8";
  };

  networking.networkmanager.enable = true;
  networking.hostName = vars.hostName;

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 8d";
    };
    settings = {
      auto-optimise-store = true;

      experimental-features = [ "nix-command" "flakes" ];
      };
    };

  system.stateVersion = vars.stateVersion;
}
