{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
(buildFHSEnv {
      name = "bitwig-fhs";

      # Put the DAW and any libraries future plugins might need in here
      targetPkgs = pkgs: with pkgs; [
        bitwig-studio
        fontconfig
        freetype
        libX11
        stdenv.cc.cc.lib
      ];

      runScript = "bitwig-studio";

      # Copy the desktop icon (using wildcards) and force it to use our new FHS wrapper
      extraInstallCommands = ''
        mkdir -p $out/share/applications $out/share/icons

        # Copy the icons so your launcher looks right
        cp -r ${bitwig-studio}/share/icons/* $out/share/icons/ 2>/dev/null || true

        # Copy the desktop file regardless of its exact name
        cp ${bitwig-studio}/share/applications/*.desktop $out/share/applications/

        # Replace the Exec line to use our FHS wrapper
        sed -i 's/^Exec=.*/Exec=bitwig-fhs %U/' $out/share/applications/*.desktop
      '';
    })

    jack2
    alsa-tools
    qjackctl # optional

    # Windows VST support
    yabridge
    yabridgectl
    wine-staging # Required for yabridge to run Windows plugins
    libsndfile        # Needed for RaveGenerator
    libXext      # Needed for mx_tune
    patchelf          # Tool to fix the plugins

    # VST plugins
    odin2
    lsp-plugins
    calf
  ];

  users.users.soma.extraGroups = [ "audio" "wheel" ];

  security.pam.loginLimits = [
    { domain = "@audio"; item = "memlock"; type = "-"; value = "unlimited"; }
    { domain = "@audio"; item = "rtprio"; type = "-"; value = "99"; }
    { domain = "@audio"; item = "nofile"; type = "soft"; value = "99999"; }
    { domain = "@audio"; item = "nofile"; type = "hard"; value = "99999"; }
  ];
}
