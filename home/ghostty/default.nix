{ pkgs, ... }:

{
  programs.ghostty = {
    package = null;
    enable = true;

    settings = {
      font-family = "BlexMono Nerd Font";
      font-size = 12;
      # Solarized Osaka Vivid theme colors
      palette = [
        "#001419"  # 0: Background base
        "#db302d"  # 1: Red
        "#849900"  # 2: Green
        "#b28500"  # 3: Yellow
        "#268bd3"  # 4: Blue
        "#d23681"  # 5: Magenta
        "#29a298"  # 6: Cyan
        "#fdf5e2"  # 7: White
        "#063540"  # 8: Bright Red
        "#f55350"  # 9: Bright Green
        "#b7f900"  # 10: Bright Yellow
        "#ffbf00"  # 11: Bright Blue
        "#46acf5"  # 12: Bright Magenta
        "#f254a0"  # 13: Bright Cyan
        "#2aeddd"  # 14: Bright White
        "#ffffff"  # 15: Black
      ];
      background = "#001419";
      foreground = "#839395";
      cursor-color = "#839395";
      selection-background = "#1a6397";
      selection-foreground = "#839395";

      # Transparency effect
      background-opacity = 0.90;
      background-blur = true;
      macos-titlebar-style = "transparent";

      # Turn on clipboard support
      clipboard-read = "allow";
      clipboard-write = "allow";

      # Shortcuts (Nix uses lists for keybinds)
      keybind = [
        "super+r=reload_config"
      ];

      window-save-state = "always";
    };
  };
}
