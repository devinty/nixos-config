{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ../../users/yuta/account.nix
    ../../modules/nixos/core/nix.nix
    ../../modules/nixos/core/networking.nix
    ../../modules/nixos/core/packages.nix
    ../../modules/nixos/hardware/nvidia.nix
    ../../modules/nixos/hardware/bluetooth.nix
    ../../modules/nixos/desktop/hyprland.nix
    ../../modules/nixos/desktop/audio.nix
    ../../modules/nixos/desktop/fonts.nix
    ../../modules/nixos/programs/fish.nix
    ../../modules/nixos/programs/flatpak.nix
  ];

  networking.hostName = "victus";
  time.timeZone = "Asia/Kolkata";

  hardware.nvidia.prime = {
    nvidiaBusId = "PCI:1:0:0";
    amdgpuBusId = "PCI:6:0:0";
  };

  system.stateVersion = "26.11";
}
