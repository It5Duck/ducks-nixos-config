# /nixos-config/modules/home/soma.nix
{ config, pkgs, ... }:

{
  home.username = "soma";
  home.homeDirectory = "/home/soma";
  home.stateVersion = "25.05"; # Matches your system version usually

  imports = [
    ./neovim.nix
  ];

  # Packages
  home.packages = with pkgs; [
    zsh-syntax-highlighting
    lazygit
    tmux
    htop
    fastfetch
    vesktop
    spotify
    libreoffice
    vlc
  ];

  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs # Only needed for Sway/Hyprland (wlroots). Plasma uses PipeWire.

      # Other useful plugins:
      obs-backgroundremoval
      obs-pipewire-audio-capture
    ];
  };

  # Shell (Zsh)
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    #initContent = "PROMPT='%B%F{green}[%n@%m:%~]$%f%b '";

    initContent = ''
      # Fix Ctrl+Backspace (backward-kill-word)
      bindkey '^H' backward-kill-word
      # Fix Ctrl+Delete (kill-word)
      bindkey '5~' kill-word

      # Ctrl+Arrow Keys
      bindkey "^[[1;5C" forward-word  # Ctrl+Right
      bindkey "^[[1;5D" backward-word # Ctrl+Left

      # Custom Prompt
      PROMPT='%B%F{green}[%n@%m:%~]$%f%b '

      #Completion
      autoload -Uz compinit && compinit
    '';

    shellAliases = {
      bevy-shell = "nix develop ~/devshells/bevy";
      ll = "ls -l";
    };
  };

  # Git
programs.git = {
    enable = true;

    settings = {
      user = {
        name = "It5Duck";
        email = "itswildduck@gmail.com";
      };
    };
  };

  # Alacritty
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        opacity = 0.9;
        padding = { x = 8; y = 8; };
      };
      font = {
        normal = { family = "Cascadia Code"; style = "Regular"; };
        size = 12.0;
      };
      colors = {
        primary = {
          background = "0x1e1e2e";
          foreground = "0xcdd6f4";
        };
      };
    };
  };

  # Session Variables
  home.sessionVariables = {
    EDITOR = "vscodium";
    TERM = "alacritty";
    BROWSER = "firefox";
  };
}
