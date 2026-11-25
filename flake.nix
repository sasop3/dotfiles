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

    vicinae-extensions = {
      url = "github:vicinaehq/extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
    	url = "github:nix-community/nixvim";
    };

  };

  outputs = inputs@{ self,nixpkgs, home-manager, nix-craftapps,vicinae-extensions, nixvim, ... }: {
	nixosConfigurations.Nix-ali-a = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";
	modules = [ 
		./configuration.nix 
		{nixpkgs.config.allowUnfree = true;}

		home-manager.nixosModules.home-manager{
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;
			home-manager.users.ali-a = import ./home.nix;
			home-manager.extraSpecialArgs = { inherit inputs; };
			home-manager.sharedModules = [
		              nixvim.homeModules.nixvim
 		           ];
		}
		
		nix-craftapps.nixosModules.default
		nixvim.nixosModules.default
	];
    };
    

};




}
