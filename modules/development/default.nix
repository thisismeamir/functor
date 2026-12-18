{ lib, ... }:

{
  imports = [
    ./git.nix
    ./neovim.nix
    ./toolchains.nix
  ];

  options.functor.development.git = {
    userName = lib.mkOption {
      type = lib.types.str;
      default = "USERNAME";
      description = "Git Author Name";
    };

    userEmail = lib.mkOption {
      type = lib.types.str;
      default = "EMAIL";
      description = "Git author email (override in home.nix or host file).";
    };
  };
}

