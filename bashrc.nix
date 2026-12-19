{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;

    bashrcExtra = ''
      PS1='\[\e[38;5;40m\]\u\[\e[0m\] est dans : \[\e[91m\]\W\[\e[0m\] \\$ '
      export PROMPT_COMMAND='printf "\033]0;%s\007" "$(basename "$PWD")"'
    '';
    
    shellAliases = {
      ll = "ls -lah";
      la = "ls -a";
      hms = "home-manager switch";
      cds = "cd /home/olivier/Documents/Scripts";
      cdnixos = "cd /etc/nixos";
      olivier = "bash /home/olivier/Documents/Scripts/olivier.sh";
    };  
  };
}
