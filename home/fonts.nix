# Fonts for graphical programs.
{ pkgs, ... }:
{
  home.packages = [ pkgs.intel-one-mono ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = [ "Intel One Mono" ];
  };
}
