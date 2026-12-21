{ ... }:
{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];

    substituters = [ "https://cache.lantian.pub/lantian" ];
    trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];

    auto-optimise-store = true;
    download-buffer-size = 524288000;
    keep-outputs = true;
    keep-derivations = true;
  };

  nix.daemonCPUSchedPolicy = "batch";
  nix.daemonIOSchedClass = "idle";

  nixpkgs.config.allowUnfree = true;
}
