{
    description = "My NixOS configuration";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    # Define which systems this flake supports
        nixosConfigurations = {

        # 1. Define the machine's name (replace <hostname>)
        "soma" = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux"; # Replace with your architecture if different

        # 2. Tell it to look in the hosts/ directory for the main config
        modules = [
          ./hosts/soma/configuration.nix
          home-manager.nixosModules.home-manager # Enable HM module here
        ];
      };
    };
  };
}
