{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bitwig-studio # My DAW

    jack2
    alsa-tools
    qjackctl # optional

    # Windows VST support
    yabridge
    yabridgectl
    wine-staging # Required for yabridge to run Windows plugins
    wineWowPackages.staging # Recommended
    libsndfile        # Needed for RaveGenerator
    xorg.libXext      # Needed for mx_tune
    patchelf          # Tool to fix the plugins

    # VST plugins
    odin2
  ];

  users.users.soma.extraGroups = [ "audio" "wheel" ];

  security.pam.loginLimits = [
    { domain = "@audio"; item = "memlock"; type = "-"; value = "unlimited"; }
    { domain = "@audio"; item = "rtprio"; type = "-"; value = "99"; }
    { domain = "@audio"; item = "nofile"; type = "soft"; value = "99999"; }
    { domain = "@audio"; item = "nofile"; type = "hard"; value = "99999"; }
  ];
}
