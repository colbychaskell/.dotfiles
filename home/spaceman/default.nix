{ config, ... }:

let
  # Spaceman writes to its config from Settings and the CLI, so link to the
  # repo copy instead of a read-only store path.
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
in
{
  home.file = {
    "Library/Application Support/Spaceman/config.toml".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/spaceman/config.toml";
    ".local/bin/spaceman".source =
      config.lib.file.mkOutOfStoreSymlink "/Applications/Spaceman.app/Contents/MacOS/spaceman";
  };
}
