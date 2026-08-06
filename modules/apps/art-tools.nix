{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    krita
    gimp
    inkscape
    pixieditor

    blender
  ];

  # Drawing Tablet Support (OpenTabletDriver)
  # moved here from configuration.nix
  hardware.opentabletdriver.enable = true;
  hardware.opentabletdriver.daemon.enable = true;
}
