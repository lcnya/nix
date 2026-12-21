{ ... }:
{
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;
  services.fstrim.enable = true;

  services.timesyncd = {
    servers = [ "time.cloudflare.com" ];
    fallbackServers = [
      "time.google.com"
      "0.nixos.pool.ntp.org"
      "1.nixos.pool.ntp.org"
      "2.nixos.pool.ntp.org"
    ];
  };
}
