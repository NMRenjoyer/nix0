{ config, lib, ... }:
let
  colors = config.lib.stylix.colors.withHashtag;

  windowColors = color: {
    border = lib.mkForce color;
    childBorder = lib.mkForce color;
  };
in
{
  wayland.windowManager.sway = {
    extraConfig = ''
      swaybg_command -
    '';

    config = {
      focus = {
        newWindow = "urgent";
        wrapping = "yes";
      };

      window = {
        border = 1;
        titlebar = false;
        hideEdgeBorders = "smart";
      };

      floating = {
        border = 1;
        titlebar = false;
      };

      colors = {
        focused = windowColors colors.base05;
        focusedInactive = windowColors colors.base00;
        unfocused = windowColors colors.base00;
      };
    };
  };
}
