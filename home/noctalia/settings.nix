{ inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      # Theme
      theme = {
        mode = "dark";
        sourcce = "builtin";
        builtin = "Catppuccin";
      };

      # fond d' ecran
      wallpaper = {
        enabled = true;
      };
    };
  };
}
