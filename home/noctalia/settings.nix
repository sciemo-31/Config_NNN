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
        source = "builtin";
        builtin = "Catppuccin";
      };

      # fond d' ecran
      wallpaper = {
        enabled = true;
      };

      # Workspaces
      widget.workspaces = {
        hide_when_empty = true;
      };
    };
  };
}
