# Terminal multiplexer.
{ config, pkgs, ... }:
{
  imports = [ ./dotfiles.nix ];

  home.packages = [ pkgs.zellij ];

  xdg.configFile."zellij/config.kdl".source = config.custom.dotfiles.link ./zellij/config.kdl;
}
