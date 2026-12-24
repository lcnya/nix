{ ... }:
{
  networking.hostName = "mikuri";
  networking.networkmanager.enable = true;

  services.resolved.enable = true;

  programs.nm-applet.enable = true;
}
