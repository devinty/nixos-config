{ pkgs, ... }:

{
  users.users.yuta = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [ ];
  };
}
