{ config, lib, pkgs, ... }:

let
  # Absolute path to your local functor checkout for writable out-of-store symlinks
  functorPath = "${config.home.homeDirectory}/functor";
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # Required by molten-nvim remote#host#Require("python3")
    withPython3 = true;
    extraPython3Packages = ps: with ps; [
      pynvim
      jupyter-client
      cairosvg
      pnglatex
      plotly
      pyperclip
    ];

    # Required by 3rd/image.nvim (Kitty backend)
    extraLuaPackages = ps: [ ps.magick ];

    # Wrapped into Neovim's PATH only (keeps your global shell PATH clean)
    extraPackages = with pkgs; [
      # Wayland clipboard & core search/treesitter build deps
      wl-clipboard
      gcc
      gnumake
      tree-sitter
      ripgrep
      fd

      # Image & REPL runtime deps (image.nvim, iron.nvim)
      imagemagick
      luajit

      # Formatters expected by conform.nvim
      clang-tools # provides clang-format & clangd
      black
      prettier
      stylua
      nixfmt

      # Nix LSP for editing functor itself
      nixd
    ];
  };

  # Prevent programs.neovim from writing init.lua into our out-of-store symlink
  xdg.configFile."nvim/init.lua".enable = lib.mkForce false;

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${functorPath}/modules/development/nvim";
}
