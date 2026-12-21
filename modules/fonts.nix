{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    cantarell-fonts
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    ttf-bitstream-vera
    dejavu_fonts
    liberation_ttf
    open-sans

    nerd-fonts.fira-code
    nerd-fonts.iosevka
    nerd-fonts.jetbrains-mono
    nerd-fonts.meslo-lg
    nerd-fonts.symbols-only
    nerd-fonts.caskaydia-cove
    nerd-fonts.hack
    nerd-fonts.noto

    source-code-pro
    source-han-sans
    anonymousPro
    caladea
    fira-mono
    material-symbols
    plus-jakarta-sans
    roboto-mono
    rubik
    sarasa-gothic
    twemoji-color-font
    ubuntu-classic
    terminus_font
    terminus_font_ttf
  ];
}
