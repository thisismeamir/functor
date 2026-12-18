{ ... }:

{
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    PAGER = "less -FRX";
    # Keep less history out of $HOME
    LESSHISTFILE = "-";
  };

  home.sessionPath = [
    "$HOME/.local/bin"
  ];
}

