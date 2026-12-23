# Defaults for machines with a graphical environment
{ pkgs, ... }:
{
  imports = [
    ./base.nix
    ../fonts.nix
    ../ghostty.nix
    ../obsidian.nix
  ];

  programs.firefox = {
    enable = true;
    package = pkgs.firefox;
  };
}
