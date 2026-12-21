{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.11";
    unstable-pkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-on-droid = {
      url = "github:nix-community/nix-on-droid";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = { nixpkgs, home-manager, unstable-pkgs, stylix, nix-on-droid, nix-index-database, ... }@inputs:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
      };
    };
    unstable = import unstable-pkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in
  {
    nixosConfigurations = {
      lapnix = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs system unstable;};
        modules = [ 
          ./nixos/configuration.nix
          ./nixos/lapnix-hardware-configuration.nix
          stylix.nixosModules.stylix
          ./stylix.nix
          ./programs/CLIminimal.nix
          ./programs/GUIminimal.nix
          ./programs/desktopWeb.nix
          ./programs/dev.nix
          ./programs/gaming.nix
          {config.gaming.enable = true;}
          nix-index-database.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.users.user = import ./home.nix;
          }
        ];
      };
      mori = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs system unstable; };
        modules = [ 
          ./nixos/configuration.nix
          ./nixos/mori-hardware-configuration.nix
          # stylix cooked on unstable and stable 
          stylix.nixosModules.stylix
          ./stylix.nix
          ./programs/CLIminimal.nix
          ./programs/GUIminimal.nix
          ./programs/desktopWeb.nix
          ./programs/dev.nix
          ./programs/gaming.nix
          {config.gaming.enable = true;}
          ./programs/work.nix
          ./programs/jellyfin.nix
          nix-index-database.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.users.user = import ./home.nix;
          }
        ];
      };
    };

    nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
      pkgs = import nixpkgs { system = "aarch64-linux"; };
      specialArgs = { inherit inputs system unstable; };
      modules = [ 
        ./stylix.nix
        ./programs/CLIminimal.nix
        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.users.default = import ./home.nix;
        }
      ];
      #home-manager.users.default = import ./home.nix;
    };
    # setup for non-nixos devices
    # https://www.reddit.com/r/NixOS/comments/18eomkl/comment/kcrijan/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
    # https://github.com/kaleocheng/nix-dots
    homeConfigurations = {
      #steam deck
      deck = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {system = "x86_64-linux"; };
        modules = [ 
          #stylix.nixosModules.stylix
          #./stylix.nix
          ./home.nix
          ./hosts/steamdeck.nix
        ];
      };
    };
  };
}
