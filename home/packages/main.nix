{ pkgs, ... }:

{
  import = [
    ./dev.nix
    ./applications.nix
    ./utilities.nix
    ./theming.nix
  ];
}
