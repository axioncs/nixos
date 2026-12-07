{ config, ... }:

{
  imports = [
    ../../modules/nixos/audio.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/filesystems.nix
    ../../modules/nixos/nix.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/packages.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/sddm.nix
    ../../modules/nixos/fonts.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/xdg.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/sysctl.nix
    ../../modules/nixos/agenix.nix
    ../../modules/nixos/navidrome.nix
    ../../modules/nixos/waydroid.nix
    ../../modules/nixos/hermes.nix
  ];

  networking.hostName = config.axioncs.hostname;
  system.stateVersion = config.axioncs.stateVersion;
}
