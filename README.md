# nixos config

configuration.nix only imports. One topic per file in modules/.

| file | what |
|---|---|
| nix.nix | flakes, kernel cache, nix daemon, unfree |
| boot.nix | systemd-boot, stock kernel + (cachyos) entry, kernel params/modules |
| system.nix | timezone, locale, keyboard, printing, fstrim, NTP |
| networking.nix | hostname, NetworkManager, resolved, avahi |
| users.nix | nya, fish, groups |
| filesystems.nix | /mnt/a Asriel, /mnt/c Chara, /mnt/g Gaster |
| hardware.nix | NVIDIA, bluetooth, i2c, lact, openrgb, steam-hardware |
| audio.nix | PipeWire |
| desktop.nix | Ly, Hyprland, polkit, portals, keyring, gvfs |
| fonts.nix | fonts |
| performance.nix | CachyOS tuning: sysctl, zram, ananicy, scx, udev, limits, oomd, journald |
| gaming.nix | Steam, Proton-GE, gamemode, gamescope, mangohud |
| recording.nix | OBS, virtual camera, VA-API |
| dev.nix | compilers, direnv, nix-ld |
| packages.nix | all other packages by category (+ zen browser) |

Your own `hardware-configuration.nix` stays as it is.
