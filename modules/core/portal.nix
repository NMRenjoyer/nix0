{ pkgs, ... }: {
  xdg.portal.wlr = {
    enable = true;
    settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.fuzzel}/bin/fuzzel -d";
    };
  };
}
