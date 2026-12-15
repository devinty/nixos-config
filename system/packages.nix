{ pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    git
      gh
      wget
      curl
      neovim
      kitty
      vimPlugins.LazyVim
      kdePackages.dolphin
      waypaper
      darkly
      nwg-look
      qt6Packages.qt6ct
      fsel
      awww
      brightnessctl
      xdg-desktop-portal
      hyprtoolkit
      fzf
      imv
      yazi
      starship
      fastfetch
      bluetui
      efibootmgr
      fishPlugins.done
      fishPlugins.fzf-fish
      fishPlugins.forgit
      fishPlugins.hydro
      fzf
      fishPlugins.grc
      grc
      eza
      zoxide
      bat
      bibata-cursors
      wl-clipboard
      hyprpicker
      ];

}
