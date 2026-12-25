{ ... }:
{
  networking.hostName = "mikuri";
  networking.networkmanager.enable = true;

  environment.etc.issue.text = ''
    Mikuri
 
  '';

  services.resolved.enable = true;

  programs.nm-applet.enable = true;
}
