{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    wget
    curl
    efibootmgr
    brightnessctl
    tree
  ];
}
