{ config, pkgs, inputs, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # ---- apps ----
      (discord.override { withVencord = true; })
      inputs.flea.packages.${pkgs.stdenv.hostPlatform.system}.default
      pulseaudio
      papirus-folders
      vscode
      zed-editor
      vlc
      mpv
      easyeffects
      pavucontrol
      prismlauncher
      wine
      nautilus
      mousepad
      meld
      flameshot
      nsxiv
      zenity
      kdePackages.kdialog
      bluetui
      pulsemixer
      pamixer
      playerctl
      adw-gtk3
      (papirus-icon-theme.override { color = "palebrown"; })
      kdePackages.breeze
      kdePackages.kimageformats
      qt6.qtsensors
    ])

    ++ (with pkgs; [
      # ---- shell ----
      gawk
      grim
      slurp
      imagemagick
      (pkgs.quickshell.overrideAttrs (o: {
        buildInputs = o.buildInputs ++ [ pkgs.qt6.qtimageformats ];
      }))
      caelestia-cli
      awww
      hypridle
      hyprlock
      hyprpicker
      hyprpolkitagent
      hyprshot
      uwsm
      wlogout
      rofi
      dunst
      matugen
      brightnessctl
      ddcutil
      wtype
      wl-clipboard
      cava
      libcava
      aubio

      # ---- terminal n cli ----
      kitty
      leaf-markdown-viewer
      fish
      starship
      zoxide
      fzf
      eza
      ripgrep
      jq
      yazi
      fastfetch
      btop-cuda
      duf
      tree
      trash-cli
      bat
      glow
      gum
      chafa
      cowsay
      cmatrix
      nano
      nano-syntax-highlighting
      neovim
      git
      gh
      less
      which
      bc
      pv
      socat
      rsync
      lsof
      inotify-tools
      rhash
      ani-cli
      yt-dlp
      kew
      tesseract
      libqalculate
      man-db
      man-pages
      xdg-user-dirs
      xdg-utils
      exiftool
      xdelta
      netcat-openbsd
      inetutils
      bind
      xhost

      # ---- tools ----
      _7zz
      ffmpeg
      unrar
      unzip
      zip
      zpaq
      htop
      curl
      wget
      pciutils
      usbutils
      hdparm
      i2c-tools
      smartmontools
      hwinfo
      dmidecode
      sysfsutils
      ethtool
      lsb-release
      libgsf
      libopenraw
      poppler
      ffmpegthumbnailer
      ifuse
      config.boot.kernelPackages.cpupower

      # ---- fs ----
      e2fsprogs
      dosfstools
      exfatprogs

      # ---- audio ----
      alsa-utils

      # ---- GStreamer ----
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-libav
      gst_all_1.gst-plugins-rs

      # ---- languages ----
      perl
      rustc
      rust-bindgen
      nodejs
      uv
      pipx
      (python3.withPackages (ps: [
        ps.pip
        ps.defusedxml
        ps.evdev
        ps.matplotlib
        ps.mutagen
        ps.numpy
        ps.packaging
        ps.py7zr
        ps.pypresence
        ps.pywal16
        ps.textual
      ]))
    ]);

  services.flatpak.enable = true;

  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    path = [ pkgs.flatpak ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };

}
