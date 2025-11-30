# /nixos-config/modules/desktop/plasma.nix
{ pkgs, ... }:

{
  # 1. X11 & Plasma 6
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # 2. Keymaps (Hungarian)
  services.xserver.xkb = {
    layout = "hu";
    variant = "";
  };
  console.keyMap = "hu";

  # 3. Sound (Pipewire)
  # Disable PulseAudio to avoid conflicts
  services.pulseaudio.enable = false;
  # Enable RealtimeKit (crucial for Bitwig/Pipewire)
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true; # For Bitwig
  };

  # 4. Printing
  services.printing.enable = true;

  # 5. Portals & Input
  services.libinput.enable = true;

  # KDE Connect & basic desktop apps
  programs.kdeconnect.enable = true;
  programs.firefox.enable = true;
}
