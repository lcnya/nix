{ config, pkgs, ... }:
{
  environment.systemPackages =
    (with pkgs; [
      # ---- browsers and apps ----
      (discord.override { withVencord = true; })
      pulseaudio
      papirus-folders
      vscode
      vlc
      mpv
      easyeffects
      pavucontrol
      lxqt.pavucontrol-qt
      prismlauncher
      wine
      nautilus
      mousepad
      meld
      flameshot
      feh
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
      quickshell
      noctalia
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
      alacritty
      fish
      starship
      zoxide
      fzf
      eza
      ripgrep
      jq
      yazi
      fastfetch
      glances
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
      micro
      nano
      nano-syntax-highlighting
      neovim
      vim
      git
      gh
      less
      which
      bc
      pv
      socat
      rsync
      plocate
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
      texinfo
      bash-completion
      xdg-user-dirs
      xdg-utils
      exiftool
      xdelta
      netcat-openbsd
      inetutils
      bind
      xhost

      # ---- system tools ----
      _7zz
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
      lsscsi
      sg3_utils
      sysfsutils
      ethtool
      tpm2-tools
      efitools
      logrotate
      lsb-release
      accountsservice
      modemmanager
      networkmanager-openvpn
      xl2tpd
      dnsmasq
      libdvdcss
      libgsf
      libopenraw
      poppler
      ffmpegthumbnailer
      ifuse
      config.boot.kernelPackages.cpupower
      os-prober

      # ---- fs ----
      btrfs-progs
      xfsprogs
      e2fsprogs
      dosfstools
      exfatprogs
      f2fs-tools
      jfsutils
      nilfs-utils
      ntfsprogs
      ntfs3g
      mtools
      nfs-utils
      fsarchiver
      cryptsetup
      lvm2
      mdadm
      dmraid

      # ---- firmware ----
      linux-firmware
      sof-firmware
      alsa-firmware
      alsa-plugins
      alsa-utils

      # ---- GStreamer ----
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-libav
      gst_all_1.gst-plugins-rs

      # ---- languages ----
      nodejs
      perl
      uv
      pipx
      rustc
      rust-bindgen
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
