{ lib, ... }:
{
  programs.qutebrowser = {
    enable = true;
    searchEngines = {
      DEFAULT = "https://www.startpage.com/sp/search?query={}";
    };

    settings = {
      content.headers.accept_language = null;
      content.pdfjs = true;
      fonts.web.size.default = lib.mkForce 16;
      qt.args = [ "disable-http2" ];
      qt.force_platformtheme = "xdgdesktopportal";
      qt.force_software_rendering = "chromium";
      url = {
        default_page = "https://www.startpage.com/";
        start_pages = [ "https://www.startpage.com/" ];
      };
      content.blocking = {
        enabled = true;
        # Uses both hosts-file blocking and Brave's Rust ABP-style adblocker
        method = "both";
        adblock.lists = [
          "https://easylist.to/easylist/easylist.txt"
          "https://easylist.to/easylist/easyprivacy.txt"
        ];
        hosts.lists = [
          "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"
        ];
      };
    };  
    keyBindings.normal = {
      ",M" = "spawn mpv {url}";
      ",m" = "hint links spawn mpv {hint-url}";
      ";M" = "hint --rapid links spawn mpv {hint-url}";
    };
    extraConfig = ''
    '';
  };
}
