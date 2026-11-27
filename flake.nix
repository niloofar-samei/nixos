{
  description = "NixOS configuration";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
      
    waybar.url = "github:Alexays/Waybar";

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
      };

    fg42 = {
      url = "git+https://git.sr.ht/~lxsameer/FG42";
      #inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, stylix, waybar, ... }:
  let
    system = "x86_64-linux";
    fg42 = inputs.fg42.homeManagerModules.${system};
  in {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          ./stylix.nix
          stylix.nixosModules.stylix
          
          {
            nixpkgs.overlays = [ waybar.overlays.default ];
          }

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.niloofar = {
              imports = [
                ./home.nix
                fg42.default
              ];
            };

            # Optionally, use home-manager.extraSpecialArgs to pass
            # arguments to home.nix
            home-manager.extraSpecialArgs = { inherit fg42; };
          }
        ];
      };
    };
  };
}
