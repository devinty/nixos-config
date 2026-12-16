{config, pkgs, ... }:

{
    home.username = "yuta";
    home.homeDirectory = "/home/yuta";
    home.stateVersion = "26.11";
    import = [
    ./home/packages/main.nix
    ];
  }
