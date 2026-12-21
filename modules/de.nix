{ ... }:
{
  services.xserver.enable = true;

  services.displayManager.ly = {
    enable = true;
    settings = {
      session_log = ".local/state/ly-session.log";
      default_input = "password";
      hide_borders = false;
      border_fg = "0x00FFFFFF";
      initial_info_text = null;
      clock = null;
      show_tty = true;
      hide_key_hints = true;
      hide_keyboard_locks = true;
      hide_version_string = true;
      animate = false;
    };
  };

  programs.hyprland.enable = true;

  security.polkit.enable = true;
  xdg.portal.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  services.gnome.gnome-keyring.enable = true;
  services.gvfs.enable = true;
  services.blueman.enable = true;
  programs.ydotool.enable = true;
}
