# /nixos-config/modules/home/soma.nix
{ config, pkgs, ... }:

{
  home.username = "soma";
  home.homeDirectory = "/home/soma";
  home.stateVersion = "25.05";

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
    spotify
    high-tide
    cava
    cavasik
    onlyoffice-desktopeditors
    vlc
    librewolf
    tree
    xournalpp
    localsend
    virt-manager
    jdk25
    caligula
    open-webui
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

      eval "$(direnv hook zsh)"
      export DIRENV_LOG_FORMAT=""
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

  # Kitty
  programs.kitty = {
  enable = true;

  font = {
    name = "Cascadia Code";
    size = 12;
  };

  settings = {
    # Window settings
    background_opacity = "0.9";
    window_padding_width = 8;

    # Colors
    background = "#1e1e2e";
    foreground = "#cdd6f4";

    # Disable "Are you sure you want to close?" prompt
    confirm_os_window_close = 0;
    };
  };

  # Session Variables
  home.sessionVariables = {
    EDITOR = "vscodium";
    TERM = "kitty";
    BROWSER = "librewolf";
    NIXOS_OZONE_WL = "1";
  };
}
