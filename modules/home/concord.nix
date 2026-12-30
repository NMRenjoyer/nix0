{ pkgs, ...}:
{
  programs.concord= {
    enable = true;
  };
  programs.mpv = {
    enable = true;
    config = {
      # Optional: uses standard mpv VA-API decoding on your RX 9060 XT
      hwdec = "vaapi";
    };
  };

  home.packages = with pkgs; [
    yt-dlp
  ];
}
