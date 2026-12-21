{ config, pkgs, ... }:
{
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Steam / Proton
    extraPackages = [ pkgs.nvidia-vaapi-driver ];
  };
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  hardware.bluetooth.enable = true;
  hardware.i2c.enable = true;
  hardware.steam-hardware.enable = true;
  services.lact.enable = true;
  services.hardware.openrgb.enable = true;
  services.usbmuxd.enable = true;
  hardware.usb-modeswitch.enable = true;
  services.upower.enable = true;
}
