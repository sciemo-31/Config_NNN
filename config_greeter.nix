
{ config, pkgs, ... }:

{
  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      appearance = {
        scheme = "Catppuccin";
        theme_mode = "dark";
        font_family = "JetBrains Mono";
        corner_radius_scale = 1.2;
        hide_logo = true;

        power_buttons_position = "bottom-left";
        scheme_selector_position = "top-right";

        wallpaper = {
          path = "/var/lib/noctalia-greeter/wallpaper.webp";
          fill_mode = "crop";
          blur = 0.3;
          tint = 0.2;
        };
      };
    };
  };
}

