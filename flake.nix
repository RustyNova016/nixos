{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    blender_cuda.url = "github:adithyagenie/blender-cuda";

    blender-cuda = {
      url = "github:adithyagenie/blender-cuda";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    {
      nixosConfigurations = {

        zephinux =
          let
            username = "alephria"; # another username for this machine
            specialArgs = { inherit username; };
          in
          nixpkgs.lib.nixosSystem {

            inherit specialArgs;
            system = "x86_64-linux";

            modules = [
              ./configuration.nix
              ./hosts/zephinux
              ./users/${username}/nixos.nix

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = inputs // specialArgs;
                home-manager.users.${username} = import ./users/${username}/home.nix;
              }
            ];

          };

      };

    };
}
