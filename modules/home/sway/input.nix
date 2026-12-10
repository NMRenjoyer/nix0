{ lib, osConfig, ... }:
let
  xkb = osConfig.services.xserver.xkb;
in
{
  wayland.windowManager.sway.config.input = {
    "type:keyboard" = {
      xkb_layout = xkb.layout;
    }
    // lib.optionalAttrs (xkb.variant != "") { xkb_variant = xkb.variant; };

    "type:touchpad".tap = "enabled";
  };
}
