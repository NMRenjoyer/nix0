{ lib, ... }:
let
  screenshotFile = ''"$(xdg-user-dir PICTURES)/Screenshot-$(date +%Y%m%d-%H%M%S-%N).png"'';
  numpadCodes = [
    87 88 89 # 1, 2, 3
    83 84 85 # 4, 5, 6
    79 80 81 # 7, 8, 9
  ];

  workspaceBindings = lib.mergeAttrsList (
    lib.concatLists (
      lib.zipListsWith (
        workspace: numpadCode:
        let
          number = toString workspace;
        in
        map (
          code:
          let
            key = toString code;
          in
          {
            "--no-repeat Mod4+${key}" = "workspace number ${number}";
            "--no-repeat Mod4+Shift+${key}" = "move container to workspace number ${number}";
          }
        ) [ (workspace + 9) numpadCode ]
      ) (lib.range 1 9) numpadCodes
    )
  );
in
{
  wayland.windowManager.sway = {
    extraConfig = ''
      mode "resize" {
        bindcode 43 resize shrink width 10 px
        bindcode 44 resize grow height 10 px
        bindcode 45 resize shrink height 10 px
        bindcode 46 resize grow width 10 px
        bindsym Left resize shrink width 10 px
        bindsym Down resize grow height 10 px
        bindsym Up resize shrink height 10 px
        bindsym Right resize grow width 10 px
        bindsym Return mode "default"
        bindsym Escape mode "default"
      }
    '';

    config = {
      modifier = "Mod4";
      modes = { };

      keycodebindings = workspaceBindings // {
        "--no-repeat Mod4+36" = "exec foot";
        "--no-repeat Mod4+Mod1+46" = "exec swaylock";
        "--no-repeat Mod4+56" = "exec qutebrowser";
        "--no-repeat Mod4+65" = "exec fuzzel";
        "--no-repeat Mod4+40" = "exec onlyoffice-desktopeditors";
        "Mod4+r" = "exec makoctl dismiss";
        "Mod4+Shift+r" = "exec makoctl dismiss -a";
        "Mod4+Ctrl+r" = "exec makoctl restore";

        "--no-repeat Mod4+24" = "kill";
        "--no-repeat --inhibited Mod4+41" = "fullscreen toggle";
        "--no-repeat Mod4+39" = "split toggle";
        "--no-repeat Mod4+Shift+39" = "split none";
        "--no-repeat Mod4+52" = ''mode "resize"'';

        "--no-repeat Mod4+43" = "focus left";
        "--no-repeat Mod4+44" = "focus down";
        "--no-repeat Mod4+45" = "focus up";
        "--no-repeat Mod4+46" = "focus right";

        "Mod4+Shift+43" = "move left";
        "Mod4+Shift+44" = "move down";
        "Mod4+Shift+45" = "move up";
        "Mod4+Shift+46" = "move right";
      };

      keybindings = {
        "--no-repeat Print" = "exec grim ${screenshotFile}";
        "--no-repeat Mod4+Print" = ''exec geometry="$(slurp)" && grim -g "$geometry" ${screenshotFile}'';

        "--no-repeat Mod4+Left" = "focus left";
        "--no-repeat Mod4+Down" = "focus down";
        "--no-repeat Mod4+Up" = "focus up";
        "--no-repeat Mod4+Right" = "focus right";

        "Mod4+Shift+Left" = "move left";
        "Mod4+Shift+Down" = "move down";
        "Mod4+Shift+Up" = "move up";
        "Mod4+Shift+Right" = "move right";

        "--locked XF86AudioRaiseVolume" = "exec wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+";
        "--locked XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "--locked --no-repeat XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "--locked --no-repeat XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        "--locked --no-repeat XF86AudioPrev" = "exec playerctl previous";
        "--locked --no-repeat XF86AudioPlay" = "exec playerctl play-pause";
        "--locked --no-repeat XF86AudioPause" = "exec playerctl play-pause";
        "--locked --no-repeat XF86AudioStop" = "exec playerctl stop";
        "--locked --no-repeat XF86AudioNext" = "exec playerctl next";

        "--locked XF86MonBrightnessUp" = "exec brightnessctl -e4 -n2 set 5%+";
        "--locked XF86MonBrightnessDown" = "exec brightnessctl -e4 -n2 set 5%-";
      };
    };
  };
}
