{ config, lib, ... }:

let
  cfg = config.functor.desktop;
  monitorLines = lib.concatMapStringsSep "\n" (m: ''hl.config.monitor = "${m}"'') cfg.monitors;
in
{
  # Host-specific overrides loaded by ii-kid-a's hyprland.lua
  xdg.configFile."hypr/custom/variables.lua".text = ''
    -- Managed by functor (Nix Home Manager)
    terminal = "kitty"
  '';

  xdg.configFile."hypr/custom/general.lua".text = ''
    -- Managed by functor (Nix Home Manager)
    ${monitorLines}

    hl.config["decoration:blur:enabled"] = ${lib.boolToString cfg.enableBlur}
    hl.config["animations:enabled"] = ${lib.boolToString cfg.enableAnimations}
  '';
}
