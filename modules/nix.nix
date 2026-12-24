{ ... }:
{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];

    auto-optimise-store = true;
    download-buffer-size = 524288000;
  };

  nix.daemonCPUSchedPolicy = "batch";
  nix.daemonIOSchedClass = "idle";

  nixpkgs.config.allowUnfree = true;
}
