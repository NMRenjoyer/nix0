{ pkgs, ... }:

let
  passFzf = pkgs.callPackage ./picker.nix { };
in
{
  home.packages = [
    pkgs.proton-pass-cli
    passFzf
  ];

  home.sessionVariables = {
    PROTON_PASS_LINUX_KEYRING = "dbus";
  };
}