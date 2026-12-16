{ configs, ... }:

{
  imports = [
    ./packages/main.nix
    ./hardware/main.nix
  ];
}
