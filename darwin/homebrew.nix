{ username, ... }:

{
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    taps = [ "nikitabobko/tap" ];
    casks = [
      "nikitabobko/tap/aerospace"
      "obsidian"
      "raycast"
      "rex-app"
      "zen"
      "slack"
      "spotify"
      "whatsapp"
      "minecraft"
    ];
  };
}
