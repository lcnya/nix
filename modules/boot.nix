{ pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 0;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [
    "nowatchdog"
    "zswap.enabled=0"
    "vt.color=0x1f"
  ];

  boot.loader.systemd-boot.consoleMode = "max";
  boot.consoleLogLevel = 7;

  boot.kernelModules = [ "tcp_bbr" ];

  boot.blacklistedKernelModules = [ "iTCO_wdt" "sp5100_tco" "wdat_wdt" ];

  boot.extraModprobeConfig = ''
    options nvidia NVreg_InitializeSystemMemoryAllocations=0
    options snd_hda_intel power_save=0
  '';

  console.colors = [
    "000000" "aa0000" "4a7fe0" "aa5500"
    "0000aa" "aa00aa" "00aaaa" "aaaaaa"
    "555555" "ff5555" "4a7fe0" "ffff55"
    "5555ff" "ff55ff" "55ffff" "ffffff"
  ];
}
