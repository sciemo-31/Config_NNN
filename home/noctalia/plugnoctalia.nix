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

    settings = [
      {
      # --- Jour ---(ex: MERCREDI)
      show_day = true;
      day_font_size = 48;
      day_font_color = "#ffffff";
      day_letter_spacing = 12;
      day_font_path = "";

      # --- Date --- (ex: 16 Décembre 2026)
      show_date = true;
      date_font_size = 18;
      date_font_color = "#cccccc";
      date_letter_spacing = 4;
      date_format = "%d %B %Y";

      # --- Heure --- (ex: 15:23)
      show_time = true;
      time_font_size = 24;
      time_font_color = "#ffffff";
      time_letter_spacing = 2;
      use_24_hour_format = true;
      time_character = ":";
      };
     ];
  };
}
