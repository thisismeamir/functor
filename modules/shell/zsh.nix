{ config, ... }:

{
  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Only regenerate .zcompdump once every 24 hours for fast startup
    completionInit = ''
      autoload -Uz compinit
      if [[ -n ''${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
        compinit -d "''${ZDOTDIR:-$HOME}/.zcompdump"
      else
        compinit -C -d "''${ZDOTDIR:-$HOME}/.zcompdump"
      fi
    '';

    history = {
      size = 50000;
      save = 50000;
      path = "${config.xdg.stateHome}/zsh/history";
      ignoreDups = true;
      ignoreAllDups = true;
      ignoreSpace = true; # Prefix a command with a space to omit it from history
      extended = true;    # Save timestamps and durations
      share = true;       # Share history across concurrent terminals
    };

    shellAliases = {
      ls = "eza --icons=auto";
      ll = "eza -la --icons=auto --git";
      lt = "eza --tree --level=2 --icons=auto";
      cat = "bat --paging=never";
      grep = "rg";
    };

    initContent = ''
      # Vi-style editing is optional; emacs bindings keep Ctrl-A/E/R predictable
      bindkey -e

      # Case-insensitive completion and menu selection
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' menu select

      # Safe TERM fallback for remote SSH hosts lacking xterm-kitty terminfo
      if [[ "$TERM" == "xterm-kitty" ]]; then
        alias ssh="TERM=xterm-256color ssh"
      fi
    '';
  };
}

