{ pkgs, ... }:

{
  imports = [
    ./dev.nix
    ./applications.nix
    ./utilities.nix
    ./theming.nix
    ./programs.nix
    ./fish.nix
  ];
}
