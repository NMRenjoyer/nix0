{ osConfig, pkgs, ... }:
{
  imports = [
    ./appearance.nix
    ./input.nix
    ./keybindings.nix
    ./bar.nix
    ./idle.nix
    ./lock.nix
  ];

  home.packages = with pkgs; [
    brightnessctl
    grim
    playerctl
    slurp
    wl-clipboard
  ];

  programs.bash.profileExtra = ''
    if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = "1" ]; then
      exec systemd-cat --identifier=sway sway
    fi
  '';

  wayland.windowManager.sway = {
    enable = true;
    package = osConfig.programs.sway.package;
  };
}
