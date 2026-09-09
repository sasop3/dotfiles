{
  description = "A very basic flake";
  
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    
    home-manager = { 
	url = "github:nix-community/home-manager";
	inputs.nixpkgs.follows = "nixpkgs";	
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
	nixosConfigurations.Nix-ali-a = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";
	modules = [ 
		./configuration.nix 
		{nixpkgs.config.allowUnfree = true;}

		home-manager.nixosModules.home-manager{
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;
			home-manager.users.ali-a = import ./home.nix;
		}
	];
    };
  };
}
