{ pkgs, ... }:

let
  lfPreviewer = pkgs.writeShellApplication {
    name = "lf-previewer";
    runtimeInputs = with pkgs; [
      bat
      chafa
      coreutils
      file
      gnutar
      poppler-utils # provides pdftotext
      unzip
    ];
    text = builtins.readFile ./preview.sh;
  };
in
{
  programs.lf.previewer.source = "${lfPreviewer}/bin/lf-previewer";
}
