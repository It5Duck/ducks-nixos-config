{
  # 1. Enable Home Manager as a module
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  # 2. Define the configuration file for your user(s)
  home-manager.users.soma = {
    imports = [
      # The file containing the ACTUAL user configurations
      ./soma.nix
    ];
  };
}
