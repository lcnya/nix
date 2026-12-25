{ ... }:
{
  fileSystems."/mnt/n" = {
    device = "/dev/disk/by-label/nya";
    fsType = "ext4";
    options = [ "nofail" ];
  };
}
