# Helix as the default editor.
{
  config,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    # enable a nix language server and formatter globally.
    nil
    nixfmt
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
  };

  xdg.configFile = {
    "helix/config.toml".source = config.custom.dotfiles.link ./helix/config.toml;
    "helix/languages.toml".source = config.custom.dotfiles.link ./helix/languages.toml;
  };
}
