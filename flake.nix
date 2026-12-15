{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/release-26.11";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { self, nixpkgs, nix-flatpak, ... } @ inputs: 
  {
	nixosConfigurations.victus = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";
	  specialArgs = { inherit inputs; };
	  modules = [
            nix-flatpak.nixosModules.nix-flatpak
	    ./configuration.nix
	  ];
	};
  };
}
