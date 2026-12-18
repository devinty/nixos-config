{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Desktop utilities
    waypaper
    fsel
    awww
    hyprtoolkit
    hyprpicker
    wl-clipboard

    # Terminal utilities
    fastfetch
    grc
  ];
}
