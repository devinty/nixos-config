{ config, lib, pkgs, ... }:

{
  imports =
    [
    ./hardware-configuration.nix
        ./system/main.nix
    ];

  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    maxGenerations = 5;
    extraConfig = ''
      /Windows
      protocol: efi
      path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
                    '';
  };

  nixpkgs.config.allowUnfree = true;

  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "victus";

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };


  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.yuta = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
    ];
  };

  programs.firefox.enable = true;


  fonts.packages = with pkgs; [
    jetbrains-mono
      cascadia-code
  ];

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

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.flatpak.remotes = [
  {
    name = "flathub";
    location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
  }   
  ];

  services.flatpak.enable = true;

  services.flatpak.packages = [
  {
    appId = "app.zen_browser.zen";
    origin = "flathub";
  }
  ];

  system.stateVersion = "26.11";
}

