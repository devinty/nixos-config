{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Development
    gh
  ];
}
