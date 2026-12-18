{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Universal C/C++ build & inspection utilities
    cmake
    ninja
    gnumake
    pkg-config
    clang-tools
    gdb
    luarocks
    # Lightweight scripting & Nix tooling
    python3
    ruff
    uv
    gh
  ];
}
