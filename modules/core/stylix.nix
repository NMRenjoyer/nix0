{
  config,
  lib,
  pkgs,
  settings,
  ...
}: let
  cfg = settings.stylix or {};
in {
  options.theme = lib.mkOption {
    type = lib.types.attrs;
    default = {
      rounding = 20;
      bar-height = 36;
      gaps-in = 8;
      gaps-out = 8 * 2;
      active-opacity = 0.96;
      inactive-opacity = 0.92;
      blur = false;
      border-size = 2;
      animation-speed = "very-fast"; # "very-fast" | "fast" | "medium" | "slow"
    };
    description = "Theme configuration options";
  };

  config = lib.mkIf (cfg.enable or true) {
    stylix = {
      enable = true;
      polarity = cfg.polarity or "light";
      base16Scheme = cfg.base16Scheme or ./shaymin.yaml;
      image = cfg.image or ./bg.jpg;

      cursor = {
        name = "BreezeX-RosePine-Linux";
        package = pkgs.rose-pine-cursor;
        size = 20;
      };

      fonts = {
        monospace = {
          package = pkgs.maple-mono.NF;
          name = "Maple Mono NF";
        };
        sansSerif = {
          package = pkgs.rubik;
          name = "Rubik";
        };
        serif = config.stylix.fonts.sansSerif;
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
        sizes = {
          applications = 13;
          desktop = 13;
          popups = 13;
          terminal = 13;
        };
      };
    };
  };
}
