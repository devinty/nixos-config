{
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

  boot.loader.efi.canTouchEfiVariables = true;
}
