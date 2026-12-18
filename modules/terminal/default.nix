{ lib, ... }:

{
  imports = [
    ./kitty.nix
  ];

  options.functor.terminal = {
    fontSize = lib.mkOption {
      type = lib.types.number;
      default = 11;
      description = "Base font size for the terminal emulator.";
    };
  };
}

