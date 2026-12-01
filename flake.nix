{
  "description" = "calishu's dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
  in {
    nixosConfigurations = {
      nixOS = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          ./apps.nix
          ./nixos/configuration.nix

          # required dependencies for the rice
          ({ pkgs, ... }: {
            environment.systemPackages = with pkgs; [
              hyprland
              quickshell
            ];
          })
        ];
      };
    };

    homeConfigurations = {
      "calishu@nixOS" = home-manager.lib.homeManagerConfigurations {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {inherit inputs;};
        modules = [
          "./dotfiles/home.nix"
        ];
      };
    };
  };
}