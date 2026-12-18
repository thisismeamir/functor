{ config, ... }:

{
  programs.kitty = {
    enable = true;

    # Arch pacman owns the GPU-linked binary; Home Manager owns the config.
    package = null;

    shellIntegration.enableZshIntegration = true;

    font = {
      name = "IBM Plex Mono";
      size = config.functor.terminal.fontSize;
    };

    settings = {
      # Performance & Wayland hygiene
      sync_to_monitor = true;
      repaint_delay = 8;
      input_delay = 2;
      enable_audio_bell = false;
      confirm_os_window_close = 0;

      # Layout & padding
      window_padding_width = 8;
      hide_window_decorations = true;

      # Scrollback & cursor
      scrollback_lines = 10000;
      cursor_shape = "beam";
      cursor_blink_interval = 0;

      # Allow remote control for live theme reloading (matugen in Layer 6)
      allow_remote_control = "socket-only";
      listen_on = "unix:/tmp/kitty";

      # Fallback dark palette (overridden once matugen generates theme/kitty.conf)
      background = "#111111";
      foreground = "#e6e6e6";
    };

    keybindings = {
      "ctrl+shift+c" = "copy_to_clipboard";
      "ctrl+shift+v" = "paste_from_clipboard";
      "ctrl+shift+equal" = "change_font_size all +1.0";
      "ctrl+shift+minus" = "change_font_size all -1.0";
      "ctrl+shift+0" = "change_font_size all 0";
      "ctrl+shift+f" = "show_scrollback";
    };

    # globinclude silently ignores missing files, so Kitty starts cleanly
    # before Layer 6 (matugen) populates ~/.cache/functor/theme/kitty.conf.
    extraConfig = ''
      globinclude ${config.xdg.cacheHome}/functor/theme/kitty.conf
    '';
  };
}

