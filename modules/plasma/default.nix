# /nixos-config/modules/desktop/plasma.nix
{ pkgs, ... }:

{
  # 1. X11 & Plasma 6
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # 2. Keymaps
  services.xserver.xkb = {
    layout = "hu";
    variant = "";
  };
  console.keyMap = "hu";

  # 3. Sound (Pipewire)
  # Disable PulseAudio to avoid conflicts
  services.pulseaudio.enable = false;
  # Enable RealtimeKit (for Bitwig/Pipewire)
  security.rtkit.enable = true;

services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  jack.enable = true;
  
  # Allow PipeWire to use lower quantum values
  extraConfig.pipewire."92-low-latency" = {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.quantum" = 256;
      "default.clock.min-quantum" = 64;
      "default.clock.max-quantum" = 8192;
    };
  };
};

  environment.systemPackages = [
    pkgs.kdePackages.xdg-desktop-portal-kde
  ];

  # 4. Printing
  services.printing.enable = true;

  # 5. Portals and Input
  services.libinput.enable = true;

  # KDE Connect and basic desktop apps
  programs.kdeconnect.enable = true;
  programs.firefox.enable = true;

  xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      # We use 'wlr' or 'kde' based on the specific implementation
      # But for Plasma 6, 'extraPortals' is often redundant if this is set:
      extraPortals = [ pkgs.kdePackages.xdg-desktop-portal-kde ];

      config.common.default = [ "kde" ];
    };
}
