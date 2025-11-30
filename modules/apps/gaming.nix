# /nixos-config/modules/apps/gaming.nix
{ config, pkgs, lib, ... }:

{
  hardware.graphics.enable = true;

  # 32-bit support for Steam/Wine
  hardware.graphics.extraPackages = with pkgs; [
    # if config.hardware.graphics.driSupport then...
    # (Newer NixOS versions implied driSupport is strictly mapped to graphics.enable)
  ];

  # Compatibility Tools
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    # Add dependencies often needed by games not packaged in Nix
    pkg-config
    alsa-lib
    udev
    vulkan-loader
    libxkbcommon

    stdenv.cc.cc.lib

    xorg.libXext
    xorg.libSM
    xorg.libICE
    xorg.libXt
    xorg.libX11
    xorg.libXrender

    glib
    gtk3
    freetype
    curl
    libGL

  ];

  # Steam
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;

  # System Packages for Gaming
  environment.systemPackages = with pkgs; [
    lutris
    wine-staging
    prismlauncher
    osu-lazer-bin
    mangohud      # Performance overlay (optional)

    protonup-qt
  ];
}
