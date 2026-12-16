{ inputs, ... }:

{
  programs.noctalia.settings.plugins = {
    enabled = [
      "styrish/modernclock"
    ];

    source = [
      {
        name = "community";
        kind = "path";
        location = "${inputs.noctalia-community-plugins}";
        enabled = true;
      }
    ];
  };
}
