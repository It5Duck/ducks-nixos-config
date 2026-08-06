# /nixos-config/modules/apps/gaming.nix
{ config, pkgs, lib, ... }:


let
  # The 'let' block goes here, outside the main curly braces
  vesktop-fixed = pkgs.symlinkJoin {
    name = "vesktop";
    paths = [ pkgs.vesktop ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/vesktop \
        --add-flags "--enable-features=UseOzonePlatform,WebRTCPipeWireCapturer --ozone-platform=wayland"
    '';
  };
in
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

    libXext
    libSM
    libICE
    libXt
    libX11
    libXrender

    glib
    gtk3
    freetype
    curl
    libGL

  ];

nixpkgs.overlays = [
    (final: prev: {
      modrinth-app-unwrapped = prev.modrinth-app-unwrapped.overrideAttrs (old: {
        env = (old.env or {}) // {
          RUSTFLAGS = "${old.env.RUSTFLAGS or ""} -A dead_code";
        };
      });
    })
  ];

  # Steam
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;
  # System Packages for Gaming
  environment.systemPackages = with pkgs; [
    vesktop-fixed
    lutris
    wine-staging
    prismlauncher
    atlauncher
    osu-lazer-bin
    mangohud      # Performance overlay (optional)
	luanti
    protonup-qt

    appimage-run
    wget
  ];
}
