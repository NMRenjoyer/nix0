{ ... }:

{

  programs.lf.enable = true;
  imports = [
    ./bindings.nix
    ./preview.nix
    ./settings.nix
  ];
}
