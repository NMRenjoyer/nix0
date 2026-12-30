{settings, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
    ../../modules/core/amd-graphics.nix
    ./boot.nix
  ];

  networking.hostName = settings.hostName;

  home-manager = {
    extraSpecialArgs = {inherit settings;};

    useGlobalPkgs = true;
    useUserPackages = true;
    users.${settings.username} = import ./home.nix;
  };

  system.stateVersion = "26.05";
}
