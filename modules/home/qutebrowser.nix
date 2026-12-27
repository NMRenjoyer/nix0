{ lib, ... }:
{
  programs.qutebrowser = {
    enable = true;

    settings = {
      content.headers.accept_language = null;
      content.pdfjs = true;
      fonts.web.size.default = lib.mkForce 16;
      qt.args = [ "disable-http2" ];
      qt.force_platformtheme = "xdgdesktopportal";
      qt.force_software_rendering = "chromium";
    };
    extraConfig = ''
    '';
  };
}
