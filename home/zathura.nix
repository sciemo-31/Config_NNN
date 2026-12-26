{ pkgs, ... }:

{
  # Nécessaire pour que Zathura communique avec le presse-papiers Wayland (Noctalia)
  # Déjà installé dans configuration.nix
  #home.packages = with pkgs; [
  #  wl-clipboard
  #];

  programs.zathura = {
    enable = true;

    # Options équivalentes à "set ..." dans zathurarc
    options = {
      # Copie directement la sélection dans le presse-papiers standard (Ctrl + V)
      selection-clipboard = "clipboard";

      # Améliore la lisibilité et l'affichage
      adjust-open = "best-fit";
      pages-per-row = 1;
      scroll-step = 50;
      zoom-min = 10;
      guioptions = "sv"; # Affiche la barre d'état (s) et la barre de défilement verticale (v)
    };

    # Exemples de raccourcis clavier personnalisés (équivalents à "map ...")
    mappings = {
    #  "<C-i>" = "recolor"; # Basculer le mode sombre (inversion des couleurs)
    #  "D" = "toggle_page_mode"; # Basculer affichage 1 ou 2 pages
    #  "r" = "reload"; # Recharger le document
      "R" = "rotate"; # Pivoter de 90°
    #  "K" = "zoom in";
    #  "J" = "zoom out";
    };
  };
}

