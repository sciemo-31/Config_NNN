{ inputs,  pkgs, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole.enable = true;

  # Gestionnaire de fichiers par défaut
  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = "luciole.desktop";
  };


  home.packages = with pkgs; [
  # programmes
  tor-browser
  libreoffice
  rustdesk-flutter
  vlc
  gimp-with-plugins
  zathura #lecteur pdf

  # Navigateur
  firefox

  # Terminal
  alacritty
  tmux

  # Gestionnaire de fichiers
  # nautilus

  # Theme et icones
  adwaita-icon-theme

  # Outils
  tree
  espanso-wayland

  # Developpement
  python315

  # Capture d'ecran
  #grim ou slurp ou swappy
  satty

  # Reseau
  networkmanagerapplet

  # Commandes terminale
  glib
  gsettings-desktop-schemas
  dconf
  croc

  ];
}
