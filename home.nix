{config, pkgs, ... }:

{
    home.username = "yuta";
    home.homeDirectory = "/home/yuta";
    home.stateVersion = "26.11";
    imports = [
    ./home/packages/main.nix
    ];
  }
