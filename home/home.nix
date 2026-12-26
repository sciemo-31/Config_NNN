{ config, pkgs, input, ... }:

{
  imports = [
    ./noctalia/settings.nix
    ./noctalia/plugnoctalia.nix
    ./vimrc.nix
    ./bashrc.nix
    ./packages.nix
    ./zathura.nix
  ];

  home.username = "olivier";
  home.homeDirectory = "/home/olivier";

  home.stateVersion = "26.11";

  # Home-manager
  programs.home-manager.enable = true;

  # Variables Wayland
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODrIVEr = "wayland";
    XDG_SESSION_TYPE = "wayland";

  };

  # Niri
  #xdg.configFile."niri/config.kdl".source = 
  #  ./niri/config.kdl;

  # Polkit agent
  services.polkit-gnome.enable = true;

  # Gestion des fichiers
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    download = "$HOME/Téléchargement";
    documents = "$HOME/Documents";
    music = "$HOME/Musique";
    pictures = "$HOME/Images";
    videos = "$HOME/Vidéos";
  };

  # GTK
  gtk = {
    enable = true;

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
     # name = "Adwaita";
     # package = pkgs.adwaita-icon-theme;
     name = "Slot-Ars-Dark-Icons";
    };

    gtk3.extraConfig = {
      gtk-icon-theme-name = "Slot-Ars-Dark-Icons";
    };

    gtk4.extraConfig = {
      gtk4-icon-theme-name = "Slot-Ars-Dark-Icons";
    };  

    cursorTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
      size = 24;
    };
  };

  # Fonts
  fonts.fontconfig.enable = true;

}
