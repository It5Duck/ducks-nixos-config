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
    nodePackages.bash-language-server
    nixd
  ];
}
