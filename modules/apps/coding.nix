{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    vscodium
    git
    neovide
    ox
    # Toolchains
    dotnet-sdk # C#
    omnisharp-roslyn
    rustup # Rust
    rust-analyzer
    gcc
    clang-tools
    bash-language-server
    nixd
    zulu25 #Java
    tiled #Tilemap editor (used with Bevy)
    python3
    wineWow64Packages.stable
  ];
}
