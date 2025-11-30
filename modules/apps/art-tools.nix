{ config, pkgs, ... }:

{
  # 1. Main Art Applications
  environment.systemPackages = with pkgs; [
    krita
    gimp
    inkscape

    # Optional: pure ref (reference image viewer) or blender often go here
    blender
  ];

  # Drawing Tablet Support (OpenTabletDriver)
  # moved here from configuration.nix
  hardware.opentabletdriver.enable = true;
  hardware.opentabletdriver.daemon.enable = true;
}
