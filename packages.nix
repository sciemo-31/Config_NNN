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

  ];
}
