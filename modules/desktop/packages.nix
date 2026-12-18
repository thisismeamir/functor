{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    # Theming & Wayland session utilities
    matugen
    swww
    fuzzel
    wlogout
    grim
    slurp
    cliphist
    wl-clipboard
    brightnessctl
    playerctl
    hyprpicker
    hyprsunset
    wtype

    # Widget & script backends used by ii-kid-a
    libqalculate
    imagemagick
    bc
    yq-go
    yt-dlp
    ffmpeg
    aria2
    gjs

    # GTK / Qt themes
    adw-gtk3
    kdePackages.breeze
    kdePackages.breeze-icons

    # Fonts (Layer 3 terminal + Layer 6 ii-kid-a)
    ibm-plex
    material-symbols
    rubik
    readex-pro
    space-grotesk
    nerd-fonts.jetbrains-mono
    twemoji-color-font
  ];
}
