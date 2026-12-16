{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Theming
    darkly
    nwg-look
    qt6Packages.qt6ct
    bibata-cursors
    matugen
  ];
}
