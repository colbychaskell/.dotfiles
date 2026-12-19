{ username, ... }:

{
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    taps = [ "anomalyco/tap" ];
    casks = [
      "obsidian"
      "raycast"
      "rex-app"
      "zen"
      "slack"
      "anomalyco/tap/spaceman"
      "spotify"
      "whatsapp"
      "minecraft"
    ];
  };
}
