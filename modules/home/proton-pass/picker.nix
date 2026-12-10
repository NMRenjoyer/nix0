{
  writeShellApplication,
  coreutils,
  fzf,
  jq,
  proton-pass-cli,
  wl-clipboard,
  xclip,
}:

writeShellApplication {
  name = "pass-fzf";
  runtimeInputs = [
    coreutils
    fzf
    jq
    proton-pass-cli
    wl-clipboard
    xclip
  ];
  text = builtins.readFile ./pass-fzf.sh;
}