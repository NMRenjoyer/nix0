{
  programs.bash = {
    enable = true;

    initExtra = ''
      if [[ $- == *i* ]]; then
        fastfetch
      fi
    '';
  };
}
