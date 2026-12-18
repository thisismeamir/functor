{ lib, ... }:

{
  imports = [
    ./env.nix
    ./zsh.nix
    ./prompt.nix
    ./tools.nix
  ];

  options.functor.shell = {
    showBattery = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether to display the battery status module in the Starship prompt.";
    };
  };
}

