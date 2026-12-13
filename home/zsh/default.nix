{ lib, ... }:

{
  programs.zsh = {
    enable = true;
    history = {
      size = 100000;
      save = 100000;
      ignoreSpace = true;
      ignoreDups = true;
      share = true;
    };
    defaultKeymap = "viins";
    setOptions = [ "extended_glob" "null_glob" ];
    shellAliases = {
      v = "nvim";
      t = "tmux";
      ls = "ls --color=auto";
      la = "ls -lathr";
      dot = "cd $DOTFILES";
      lastmod = ''find . -type f -not -path "*/\.*" -exec ls -lrt {} +'';
      "in" = ''cd $ZETTELKASTEN/0\ Inbox/'';
      # Debug aliases
      "pstack" = "pstack";
      "pstack-llama" = ''pstack $(pgrep llama-server) 2>/dev/null || echo "No llama-server process found'';
      "llama-threads" = ''pstack $(pgrep llama-server) 2>/dev/null | grep -v "^$" || echo "No llama-server process found'';
    };
    sessionVariables = {
      VISUAL = "nvim";
      EDITOR = "nvim";
      SNACKS_TMUX = "true";
      REPOS = "$HOME/src";
      GHREPOS = "$HOME/src/github.com";
      DOTFILES = "$HOME/src/github.com/colbychaskell/.dotfiles";
      SCRIPTS = "$HOME/.local/scripts";
      ZETTELKASTEN = "$HOME/Zettelkasten";
      GOBIN = "$HOME/.local/bin";
      VCPKG_ROOT = "$HOME/vcpkg";
      # Debug tools (pstack via binutils, gdb)
      BINUTILS_PATH = "/opt/homebrew/opt/binutils/bin";
      GDB_PATH = "/opt/homebrew/bin";
      MANPAGER = "nvim +Man!";
    };
    initContent = ''
      zstyle ':completion:*' menu select

      # Add debug tools to PATH
      export PATH="$BINUTILS_PATH:$GDB_PATH:$PATH"

      if [ -n "$SSH_CONNECTION" ] && [ -z "$TMUX" ]; then
        # Link active ssh auth sock to static path
        if [ -n "$SSH_AUTH_SOCK" ]; then
          ln -sf "$SSH_AUTH_SOCK" "$HOME/.ssh/ssh_auth_sock"
        fi

        # Update env var to point to static socket path
	if [ -e "$HOME/.ssh/ssh_auth_sock" ]; then
          export SSH_AUTH_SOCK="$HOME/.ssh/ssh_auth_sock"
        fi

        # Auto launch tmux on remote host
        tmux attach -t TMUX || tmux new -s TMUX
      fi
    '';
  };
}
