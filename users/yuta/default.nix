{
  imports = [
    ../../modules/home/packages
    ../../modules/home/programs
    ../../modules/home/programs/fish.nix
  ];

  home.username = "yuta";
  home.homeDirectory = "/home/yuta";
  home.stateVersion = "26.11";
}
