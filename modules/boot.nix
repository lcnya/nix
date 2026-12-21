{ pkgs, lib, inputs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 0;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];

  boot.kernelPackages = pkgs.linuxPackages_latest;

  specialisation.cachyos.configuration = {
    system.nixos.tags = [ "cachyos" ];
    boot.kernelPackages = lib.mkForce pkgs.cachyosKernels.linuxPackages-cachyos-latest-x86_64-v3;
    boot.kernelModules = [ "ntsync" ];
  };

  boot.kernelParams = [
    "nowatchdog"
    "zswap.enabled=0"
  ];

  boot.kernelModules = [ "tcp_bbr" ];

  boot.blacklistedKernelModules = [ "iTCO_wdt" "sp5100_tco" "wdat_wdt" ];

  boot.extraModprobeConfig = ''
    options nvidia NVreg_InitializeSystemMemoryAllocations=0
    options snd_hda_intel power_save=0
  '';
}
