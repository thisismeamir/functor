{
  description = "Functor - Reproducible Arch Linux Home Manager Configuration";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      mkHome = hostModule:
      	home-manager.lib.homeManagerConfiguration {
		inherit pkgs;
		modules = [
			./home.nix
			hostModule
		];
	};
    in
    {
      homeConfigurations = {
      	"kid-a@monad" = mkHome ./hosts/monad.nix;
	"kid-a@monoid"= mkHome ./hosts/monoid.nix;
	};
    };
}
