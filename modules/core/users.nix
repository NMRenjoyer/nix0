{
  config,
  lib,
  settings,
  ...
}: {
  users = {
    mutableUsers = true;

    users.${settings.username} = {
      isNormalUser = true;

      extraGroups =
        [
          "networkmanager"
          "wheel"
        ]
        ++ lib.optional config.virtualisation.libvirtd.enable "libvirtd";
    };
  };
}
