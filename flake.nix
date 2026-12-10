{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    home-manager,
    stylix,
    ...
  }: let
    mkHost = {
      system,
      hostPath,
    }: let
      settings = builtins.fromJSON (builtins.readFile "${hostPath}/settings.json");
    in
      nixpkgs.lib.nixosSystem {
        specialArgs = {inherit settings;};

        modules = [
          {nixpkgs.hostPlatform = system;}
          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix

          hostPath
        ];
      };
  in {
    nixosConfigurations = {
      laptop = mkHost {
        system = "x86_64-linux";
        hostPath = ./hosts/laptop;
      };
      /*
      desktop = mkHost {
        system = "x86_64-linux";
        hostPath = ./hosts/desktop;
      };

      sbc = mkHost {
        system = "aarch64-linux";
        hostPath = ./hosts/sbc;
      };
      */
    };
  };
}
