{ ... }:
{
  networking.hostName = "mikuri";
  networking.networkmanager.enable = true;

  environment.etc.issue.text = ''
    nya@mikuri
      init = login.(\l)
 
  '';

  services.resolved.enable = true;

  programs.nm-applet.enable = true;
}
