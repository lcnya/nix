{ ... }:
{
  boot.supportedFilesystems = [ "ntfs" ];

  #fileSystems."/mnt/a" = {
  #  device = "/dev/disk/by-uuid/fe9b2862-78d4-47ad-b066-ab1544eb21f8";
  #  fsType = "ext4";
  #  options = [ "defaults" "nofail" "x-gvfs-show" ];
  #};

  #fileSystems."/mnt/g" = {
  #  device = "/dev/disk/by-uuid/92D6BBCDD6BBB039";
  #  fsType = "ntfs-3g";
  #  options = [ "uid=1000" "gid=100" "nofail" "x-gvfs-show" ];
  #};

  #fileSystems."/mnt/c" = {
  #  device = "/dev/disk/by-uuid/7808BA9A08BA573A";
  #  fsType = "ntfs-3g";
  #  options = [ "uid=1000" "gid=100" "nofail" "x-gvfs-show" ];
  #};
#}
