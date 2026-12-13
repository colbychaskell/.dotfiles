{ pkgs, ... }:

{
  home.packages = with pkgs; [
    delta
  ];

  programs.lazygit = {
    enable = true;
    settings = {
      gui.mouseEvents = false;
      git = {
        autoFetch = false;
        diffRenderers = [
          { command = ''delta --dark --syntax-theme="Solarized (dark)" --paging=never''; }
        ];
      };
    };
  };

  programs.git = {
    enable = true;
    ignores = [
      "*.swp"
      ".direnv/"
      ".claude/"
      "mise.toml"
    ];
    settings = {
      user.name = "Colby Haskell";
      core = {
        autocrlf = "input";
        editor = "nvim";
      };
      color.ui = "auto";
      push = {
        autoSetupRemote = true;
        default = "current";
      };
      pull.rebase = true;
      init.defaultBranch = "main";
      diff.tool = "nvimdiff";
      difftool.prompt = false;
      difftool."nvimdiff".cmd = ''nvim -d "$LOCAL" "$REMOTE"'';
    };
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };
}
