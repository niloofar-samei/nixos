{
  description = "NixOS configuration";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
      };

    fg42 = {
      url = "git+https://git.sr.ht/~lxsameer/FG42";
      #inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, fg42, stylix, ... }:

    let
      system = "x86_64-linux";
      fg42Module = fg42.homeManagerModules.${system}.default;
    in
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          system = system;

          modules = [
            ./configuration.nix
            ./stylix.nix
            stylix.nixosModules.stylix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              #home-manager.users.niloofar = import ./home.nix;

              home-manager.users.niloofar = {
                imports = [
                  ./home.nix
                  fg42Module
                ];
              };
            }
          ];
        };
      };
    };

}
