{ pkgs, ... }:
# sysctl
{
  boot.kernel.sysctl = {
    "vm.vfs_cache_pressure" = 50;
    "vm.dirty_ratio" = 10;
    "vm.dirty_background_ratio" = 3;
    "vm.page-cluster" = 0;
    "vm.swappiness" = 150;

    "kernel.nmi_watchdog" = 0;
    "kernel.printk" = "3 3 3 3";
    "kernel.kptr_restrict" = 2;
    "kernel.sysrq" = 1;

    "net.core.netdev_max_backlog" = 4096;
    "fs.file-max" = 2097152;

    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };

  # zram
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    priority = 100;
  };

  # schedulers
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
  };


  services.scx-loader = {
    enable = true;
    config = {
      default_sched = "scx_bpfland";
      default_mode = "Auto";
    };
  };


  # keep for gaming.nix
  services.power-profiles-daemon.enable = true;

  # udev (I/O, PM)
  services.udev.extraRules = ''
    # 60-ioschedulers
    ACTION=="add|change", KERNEL=="sd[a-z]*", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
    ACTION=="add|change", KERNEL=="sd[a-z]*|mmcblk[0-9]*", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="mq-deadline"
    ACTION=="add|change", KERNEL=="nvme[0-9]*", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="none"

    # 61-writeback-limits
    ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ATTR{removable}=="1", ATTR{bdi/strict_limit}="1", ATTR{bdi/max_bytes}="268435456"
    ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", KERNEL=="sd[a-z]*", ATTR{queue/rotational}=="1", ATTR{bdi/strict_limit}="1", ATTR{bdi/max_bytes}="268435456"
    ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", KERNEL=="mmcblk[0-9]*", ATTR{bdi/strict_limit}="1", ATTR{bdi/max_bytes}="268435456"
    ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="disk", ENV{ID_BUS}=="usb", ATTR{bdi/strict_limit}="1", ATTR{bdi/max_bytes}="16777216"

    # 50-sata
    ACTION=="add", SUBSYSTEM=="scsi_host", KERNEL=="host*", ATTR{link_power_management_supported}=="1", ATTR{link_power_management_policy}=="*", ATTR{link_power_management_policy}="max_performance"

    # 69-hdparm
    ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/rotational}=="1", ENV{ID_USB_DRIVER}=="", ENV{ID_BUS}=="ata", RUN+="${pkgs.hdparm}/bin/hdparm -B 254 -S 0 /dev/%k"

    # 71-nvidia
    ACTION=="add|bind", SUBSYSTEM=="pci", DRIVERS=="nvidia", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="auto"
    ACTION=="remove|unbind", SUBSYSTEM=="pci", DRIVERS=="nvidia", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", TEST=="power/control", ATTR{power/control}="on"

    # 99-cpu-dma-latency, 40-hpet-permissions (realtime audio)
    DEVPATH=="/devices/virtual/misc/cpu_dma_latency", OWNER="root", GROUP="audio", MODE="0660"
    KERNEL=="rtc0", GROUP="audio"
    KERNEL=="hpet", GROUP="audio"
  '';

  # sysd
  systemd.settings.Manager = {
    DefaultTimeoutStopSec = "10s";
    DefaultLimitNOFILE = "2048:2097152";
  };
  systemd.user.settings.Manager = {
    DefaultTimeoutStopSec = "10s";
    DefaultLimitNOFILE = "1024:1048576";
  };

  services.journald.settings.Journal.SystemMaxUse = "50M";

  systemd.tmpfiles.rules = [
    "e /var/lib/systemd/coredump - - - 3d"                                   # coredump cleanup
    "w! /sys/kernel/mm/transparent_hugepage/defrag - - - - defer+madvise"    # THP
  ];

  security.pam.loginLimits = [
    { domain = "@audio"; type = "-"; item = "rtprio"; value = "99"; }
    { domain = "@audio"; type = "-"; item = "nice"; value = "-11"; }
    { domain = "@gamemode"; type = "-"; item = "nice"; value = "-10"; }
  ];

  systemd.services.rtkit-daemon.serviceConfig.LogLevelMax = "info";
  systemd.services."user@".serviceConfig.Delegate = "cpu cpuset io memory pids";

  # oomd
  systemd.oomd = {
    enable = true;
    enableSystemSlice = true;
  };
  systemd.slices.system.sliceConfig.ManagedOOMMemoryPressureLimit = "80%";
  systemd.user.slices.session.sliceConfig.ManagedOOMPreference = "omit";
}
