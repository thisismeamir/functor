{ lib, ... }:

{
  imports = [
    ./ii.nix
    ./custom-hypr.nix
    ./packages.nix
  ];

  options.functor.desktop = {
    monitors = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ", preferred, auto, 1" ];
      description = "Hyprland monitor rules written to custom/general.lua.";
    };

    enableBlur = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Hyprland blur in custom/general.lua.";
    };

    enableAnimations = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable Hyprland animations in custom/general.lua.";
    };
  };
}
