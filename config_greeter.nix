
{ config, pkgs, ... }:

{
  # Police
  fonts.packages = with pkgs; [
    jetbrains-mono
  ];

  # Noctalia Greeter
  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      appearance = {
        # Thème Catppuccin
        scheme = "Catppuccin";
        theme_mode = "dark";

        # Apparence générale
        font_family = "JetBrains Mono";
        corner_radius_scale = 1.3;
        hide_logo = true;

        # Position des commandes
        power_buttons_position = "bottom-left";
        scheme_selector_position = "top-right";

        # Fond d'écran
        wallpaper = {
          path = "${./wallpaper/nebuleuse.jpg}";
          fill_mode = "crop";
          blur = 0.25;#valeur entre 0 (net) et 1 (flou Max)
          tint = 0.35;
        };
      };

      # Horloge
      clock = {
        enabled = true;
        position = "above-panel";
        time_format = "{:%H:%M}";
        date_format = "%A %d %B %Y";
        time_font_size = 64;
        date_font_size = 16;
      };
    };
  };
}

