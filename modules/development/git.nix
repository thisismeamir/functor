{ config, ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = config.functor.development.git.userName;
        email = config.functor.development.git.userEmail;
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      merge.conflictstyle = "zdiff3";
      diff.colorMoved = "default";
      core.editor = "nvim";
    };

    ignores = [
      # Nix & direnv artifacts
      ".direnv/"
      "result"
      "result-*"

      # Editor & OS noise
      "*.swp"
      "*.swo"
      "*~"
      ".DS_Store"
    ];
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      line-numbers = true;
      side-by-side = false;
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      gui.nerdFontsVersion = "3";
      git.paging = {
        colorArg = "always";
        pager = "delta --dark --paging=never";
      };
    };
  };
}

