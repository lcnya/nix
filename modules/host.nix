{ ... }:
{
  networking.hostName = "mikuri";
  networking.networkmanager.enable = true;

  services.resolved.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  programs.nm-applet.enable = true;
}
