{ pkgs, ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
      starship init fish | source
      zoxide init fish | source
      alias nrs 'sudo nixos-rebuild switch --flake ~/nixos-config#victus'
      alias ls 'eza --icons always'
      cd
    '';
  };

  users.defaultUserShell = pkgs.fish;
}
