{ ... }:

{
  programs.lf = {
    keybindings = {
      # Navigation & toggles
      "." = "set hidden!";
      "<enter>" = "open";
      "gh" = "cd ~";
      "gc" = "cd ~/.config";
      "gd" = "cd ~/Downloads";

      # File actions
      "D" = "delete";
      "x" = "cut";
      "y" = "copy";
      "p" = "paste";
      "r" = "rename";
    };

    cmdKeybindings = {
      "<c-j>" = "cmd-history-next";
      "<c-k>" = "cmd-history-prev";
    };
  };
}
