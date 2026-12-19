{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Outils de base
    git
    vim
    wget
    curl
    alacritty
    fuzzel
    xwayland-satellite
    
    # programmes
    tor-browser
    libreoffice
    rustdesk-flutter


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

  ];
}
