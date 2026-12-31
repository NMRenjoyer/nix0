{
services.mako = {
  enable = true;
  settings = {
    anchor = "top-right";
    layer = "overlay";       # show pop-ups above fullscreen windows
    default-timeout = 5000;  # ms (mako doesn't auto-expire by default)
    max-visible = 5;
    width = 340;
    height = 120;
    margin = "12";
    padding = "12";
    border-size = 2;
    border-radius = 6;
    font = "sans-serif 10";
    background-color = "#1e1e2e";
    text-color = "#cdd6f4";
    border-color = "#89b4fa";

    # Keep urgent notifications on screen until dismissed
    # (mako uses "high" for FreeDesktop critical urgency)
    "urgency=high" = {
      border-color = "#f38ba8";
      default-timeout = 0;
    };

    # Toggle with: makoctl mode -t do-not-disturb
    "mode=do-not-disturb" = {
      invisible = 1;
    };
  };
};
}
