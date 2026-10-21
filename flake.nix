{
  description = "A very basic flake";
  
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    
    home-manager = { 
	url = "github:nix-community/home-manager";
	inputs.nixpkgs.follows = "nixpkgs";	
    };

    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
# look = {
#	url = "github:kunkka19xx/look?dir=apps/linows";
#	inputs.nixpkgs.follows = "nixpkgs";
#
 #   };

  };

  outputs = { self,nixpkgs, home-manager, nix-craftapps, ... }: {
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
		
		nix-craftapps.nixosModules.default

		#look.nixosModules.default
		#{ programs.lookapp.enable = true; }
	];
    };
    

};




}
