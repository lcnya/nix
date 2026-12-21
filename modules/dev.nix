{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    gcc
    clang
    lld
    mold
    gnumake
    cmake
    ninja
    meson
    pkg-config
    ccache
    gdb
    strace
    perf
    nix-output-monitor
  ];

  programs.nix-ld.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  environment.variables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
}
