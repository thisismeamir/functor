{ config, lib, ... }:

let
  cfg = config.functor.desktop;

  # Split "output, mode, position, scale" strings into hl.monitor({...}) calls
  mkMonitorLua = m:
    let
      parts = map lib.strings.trim (lib.splitString "," m);
      output = builtins.elemAt parts 0;
      mode = builtins.elemAt parts 1;
      position = builtins.elemAt parts 2;
      scale = builtins.elemAt parts 3;
    in
    ''
      hl.monitor({
        output = "${output}",
        mode = "${mode}",
        position = "${position}",
        scale = "${scale}",
      })
    '';

  monitorBlocks = lib.concatMapStringsSep "\n" mkMonitorLua cfg.monitors;
in
{
  # Host-specific overrides loaded by ii-kid-a's hyprland.lua
  xdg.configFile."hypr/custom/variables.lua".text = ''
    -- Managed by functor (Nix Home Manager)
    terminal = "kitty -1"
  '';

  xdg.configFile."hypr/custom/general.lua".text = ''
    -- Managed by functor (Nix Home Manager)
    ${monitorBlocks}

    hl.config({
      decoration = {
        blur = {
          enabled = ${lib.boolToString cfg.enableBlur},
        },
      },
      animations = {
        enabled = ${lib.boolToString cfg.enableAnimations},
      },
    })
  '';
}
