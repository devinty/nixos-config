{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Applications
    kitty
    kdePackages.dolphin
    imv
    yazi
    bluetui
  ];
}
