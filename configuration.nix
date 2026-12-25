{ ... }:
{
  imports = [
    # base
    ./hardware-configuration.nix
    ./modules/users.nix
    ./modules/boot.nix
    ./modules/host.nix
    ./modules/sys.nix
    ./modules/nix.nix
    #./modules/fs.nix

    # hardware
    ./modules/hardware.nix
    ./modules/audio.nix

    # de
    ./modules/fonts.nix
    ./modules/de.nix

    ./modules/power.nix
    ./modules/game.nix
    ./modules/rec.nix
    ./modules/dev.nix

    # packages
    ./modules/pkgs.nix
    ./modules/zen.nix
  ];

  # don't change ts
  system.stateVersion = "26.11";
}
