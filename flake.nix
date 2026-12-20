{
  description = "Nixos Unstable + Niri + Noctalia + Home-Manager";

  inputs = {
   nixpkgs.url = "github:Nixos/nixpkgs/nixos-unstable";

   home-manager = {
     url = "github:nix-community/home-manager/master";
     inputs.nixpkgs.follows = "nixpkgs";

   };


   noctalia = {
     url = "github:noctalia-dev/noctalia";
     inputs.nixpkgs.follows = "nixpkgs";

   };
  
   noctalia-community-plugins = {
     url = "github:noctalia-dev/community-plugins";
     flake = false;
   };

   luciole.url = "github:noctalia-dev/luciole";

  };


   outputs = inputs@{
     self,
     nixpkgs,
     home-manager,
     ...
   }: {
     nixosConfigurations."pc-nixos" = nixpkgs.lib.nixosSystem {
       system = "x86_64-linux";

       specialArgs = {
         inherit inputs;
       };

     modules = [
       ./configuration.nix

       home-manager.nixosModules.home-manager

       {
	 home-manager = {
	   useGlobalPkgs = true;
	   useUserPackages = true;

	   extraSpecialArgs = {
	     inherit inputs;
	   };

	 users.olivier = import ./home/home.nix;
       };
     }
   ];
  };
 };
}	 
