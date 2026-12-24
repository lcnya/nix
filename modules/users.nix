{ pkgs, ... }:
{
  programs.fish.enable = true;

  security.doas = {
    enable = true;
    extraRules = [
      {
        users = [ "nya" ];
        keepEnv = true;
        persist = true;
      }
    ];
  };

  security.sudo.enable = true;

  programs.git = {
    enable = true;
    config.safe.directory = "/home/nya/.nix";
  };

  users.users."nya" = {
    isNormalUser = true;
    description = "Nya";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "audio"
      "video"
      "gamemode"
      "i2c"
    ];
  };
}
