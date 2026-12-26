{ pkgs, lib, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_cachyos-lto-znver4;
  boot.kernelParams = [
    "amd_pstate=active"
    "clearcpuid=514"
    "quiet"
    "splash"
    "loglevel=3"
    "udev.log_priority=3"
    "rd.udev.log_level=3"
    "rd.systemd.show_status=false"
    "amdgpu.dcdebugmask=0x10"
    "amdgpu.gttsize=24576"
  ];

  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 5;
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelModules = [ "cfg80211" "ntsync" "udmabuf" ];
  boot.initrd.kernelModules = [ "amdgpu" ];

  boot.plymouth.enable = true;
  boot.tmp.cleanOnBoot = true;
}
