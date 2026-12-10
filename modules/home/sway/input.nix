{ lib, osConfig, ... }:
let
  xkb = osConfig.services.xserver.xkb;
in
{
  wayland.windowManager.sway.config.input = {
    "type:keyboard" = {
      xkb_layout = xkb.layout;
      xkb_numlock = "enabled";
    }
    // lib.optionalAttrs (xkb.variant != "") { xkb_variant = xkb.variant; };

    "type:touchpad".tap = "enabled";
  };
}
