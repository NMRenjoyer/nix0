{ config, lib, pkgs, ...}:
let
  concordPicker = pkgs.writeShellScript "concord-lf-picker" ''
    if [ -n "''${CONCORD_PICKER_OUTPUT:-}" ]; then
      exec ${pkgs.lf}/bin/lf -selection-path "$CONCORD_PICKER_OUTPUT"
    fi
    exec ${pkgs.lf}/bin/lf -print-selection
  '';

# Load KLIPY_API_KEY at runtime so the secret stays out of git and /nix/store.
  concordWithKlipy = lib.hiPrio (pkgs.writeShellScriptBin "concord" ''
    key_file="''${XDG_CONFIG_HOME:-$HOME/.config}/concord/klipy-api-key"
    if [ -z "''${KLIPY_API_KEY:-}" ] && [ -r "$key_file" ]; then
      IFS= read -r KLIPY_API_KEY < "$key_file" || true
      KLIPY_API_KEY="''${KLIPY_API_KEY%$'\r'}"
      if [ -n "$KLIPY_API_KEY" ]; then
        export KLIPY_API_KEY
      fi
    fi
    exec ${config.programs.concord.package}/bin/concord "$@"
  '');
in
{

  programs.concord= {
    enable = true;
  settings = {
      # Carry over any existing sections/keys from ~/.config/concord/config.toml here
      composer = {
        picker_cmd = "${concordPicker}";
      };
    };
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
    concordWithKlipy
  ];
}
