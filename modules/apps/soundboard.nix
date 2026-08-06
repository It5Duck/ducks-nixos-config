{ pkgs, ... }:

let
  # This creates the script as a system package automatically.
  # No need to manually create .sh files in your home folder!
  launchpad-bridge = pkgs.writeShellScriptBin "launchpad-bridge" ''
    # Find the Launchpad device name automatically (roughly) or hardcode it
    # Ideally, replace "Launchpad MK2" with the exact name from 'aseqdump -l'
    DEVICE_NAME="Launchpad MK2"

    ${pkgs.alsa-utils}/bin/aseqdump -p "$DEVICE_NAME" | \
    while IFS=" ," read src ev1 ev2 ch label1 data1 label2 data2 rest; do
        if [[ "$ev1" == "Note" && "$ev2" == "on" ]]; then
            case "$data1" in
                # Map Launchpad buttons to Keyboard Shortcuts
                11) ${pkgs.xdotool}/bin/xdotool key ctrl+alt+1 ;;
                12) ${pkgs.xdotool}/bin/xdotool key ctrl+alt+2 ;;
                13) ${pkgs.xdotool}/bin/xdotool key ctrl+alt+3 ;;
            esac
        fi
    done
  '';
in
{
  # 1. Enable Flatpak for Soundux
  services.flatpak.enable = true;

  # 2. Install Audio Tools & The Bridge Script
  environment.systemPackages = with pkgs; [
    easyeffects       # For advanced voice effects
    # lyrebird        # Uncomment if you prefer the simple GTK voice changer

    # Dependencies for the script
    alsa-utils
    xdotool

    # The custom script defined above
    launchpad-bridge
  ];

  # Optional: Open firewall ports if Soundux needs local network features
  # networking.firewall.allowedTCPPorts = [ ... ];
}
