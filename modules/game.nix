{ pkgs, ... }:

let
  gamePerformance = pkgs.writeShellApplication {
    name = "game-performance";
    runtimeInputs = [ pkgs.power-profiles-daemon pkgs.systemd pkgs.gnugrep ];
    text = ''
      if ! powerprofilesctl list | grep -q 'performance:'; then
        exec "$@"
      fi

      if [ -n "''${GAME_PERFORMANCE_SCREENSAVER_ON:-}" ]; then
        exec powerprofilesctl launch -p performance \
          -r "Launched with game-performance" -- "$@"
      else
        exec systemd-inhibit --why "game-performance is running" powerprofilesctl launch \
          -p performance -r "Launched with game-performance" -- "$@"
      fi
    '';
  };
in

{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    protontricks.enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };

  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings.general.renice = 10;
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  environment.systemPackages = with pkgs; [
    gamePerformance
    mangohud
    goverlay
    winetricks
    vulkan-tools
  ];
}
