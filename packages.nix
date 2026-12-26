{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Outils de base
    git
    vim
    wget
    curl
    fuzzel
    xwayland-satellite
    

    # Information systeme
    fastfetch

    # Wayland
    wl-clipboard
    brightnessctl
    playerctl

    # Polkit
    polkit_gnome

    # Reseau
    networkmanagerapplet

    # Outils utiles pour diagnostiquer et gérer les sorties audio
    pavucontrol # interface graphique de contrôle du volume
    alsa-utils # Outils en ligne de commande (alsamixer, aplay)

  ];
}
