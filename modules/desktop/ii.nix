{ config, lib, ... }:

let
  iiDots = ./ii;
in
{
  # Vendored ii-kid-a configs tracked directly inside functor (modules/desktop/ii)
  # Intentionally omits fish, starship.toml, zshrc.d, and kitty (owned by Layers 2-3)
  xdg.configFile = {
    # Quickshell desktop shell
    "quickshell/ii" = {
      source = "${iiDots}/quickshell/ii";
      recursive = true;
    };

    # Hyprland Lua core, idle, and lockscreen (custom/* is managed in custom-hypr.nix)
    "hypr/hyprland.lua".source = "${iiDots}/hypr/hyprland.lua";
    "hypr/hypridle.conf".source = "${iiDots}/hypr/hypridle.conf";
    "hypr/hyprlock.conf".source = "${iiDots}/hypr/hyprlock.conf";
    "hypr/hyprland" = {
      source = "${iiDots}/hypr/hyprland";
      recursive = true;
    };
    # Link hyprlock scripts individually so hyprlock/colors.conf stays mutable for matugen
    "hypr/hyprlock/check-capslock.sh".source = "${iiDots}/hypr/hyprlock/check-capslock.sh";
    "hypr/hyprlock/status.sh".source = "${iiDots}/hypr/hyprlock/status.sh";

    # Matugen theming, GTK/Qt/Kvantum, launcher, and session configs
    "matugen" = {
      source = "${iiDots}/matugen";
      recursive = true;
    };
    # Keep fuzzel/fuzzel_theme.ini mutable for matugen
    "fuzzel/fuzzel.ini".source = "${iiDots}/fuzzel/fuzzel.ini";

    "Kvantum/Colloid" = {
      source = "${iiDots}/Kvantum/Colloid";
      recursive = true;
    };
    "Kvantum/MaterialAdw" = {
      source = "${iiDots}/Kvantum/MaterialAdw";
      recursive = true;
    };
    "Kvantum/kvantum.kvconfig".source = "${iiDots}/Kvantum/kvantum.kvconfig";

    "kde-material-you-colors" = {
      source = "${iiDots}/kde-material-you-colors";
      recursive = true;
    };
    "wlogout" = {
      source = "${iiDots}/wlogout";
      recursive = true;
    };
    "xdg-desktop-portal" = {
      source = "${iiDots}/xdg-desktop-portal";
      recursive = true;
    };
    "mpv/mpv.conf".source = "${iiDots}/mpv/mpv.conf";
    "fontconfig/fonts.conf".source = "${iiDots}/fontconfig/fonts.conf";
  };

  # Seed mutable matugen-generated files on first switch so hyprlock/fuzzel boot cleanly
  home.activation.initIiMutableThemes = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "${config.xdg.configHome}/hypr/hyprlock"
    mkdir -p "${config.xdg.configHome}/fuzzel"
    mkdir -p "${config.xdg.configHome}/Kvantum/MaterialYouExpressive"
    mkdir -p "${config.xdg.stateHome}/quickshell/user/generated/wallpaper"

    if [ ! -f "${config.xdg.configHome}/hypr/hyprlock/colors.conf" ]; then
      cp "${iiDots}/hypr/hyprlock/colors.conf" "${config.xdg.configHome}/hypr/hyprlock/colors.conf"
      chmod u+w "${config.xdg.configHome}/hypr/hyprlock/colors.conf"
    fi

    if [ ! -f "${config.xdg.configHome}/fuzzel/fuzzel_theme.ini" ]; then
      cp "${iiDots}/fuzzel/fuzzel_theme.ini" "${config.xdg.configHome}/fuzzel/fuzzel_theme.ini"
      chmod u+w "${config.xdg.configHome}/fuzzel/fuzzel_theme.ini"
    fi
  '';
}
