{ pkgs, ... }:

{
  home.packages = with pkgs; [

  # Navigateur
  firefox

  # Terminal
  foot

  # Gestionnaire de fichiers
  nautilus

  # Theme et icones
  adwaita-icon-theme

  # Outils
  tree

  # Developpement
  # python3

  # Capture d'ecran
  #grim ou slurp ou swappy

  # Reseau
  networkmanagerapplet

  ];
}
