{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  home.username = "calishu";
  home.homeDirectory = "/home/calishu";
  home.stateVersion = "26.05";

  xdg.configFile = {
    "hypr".source = ./dotfiles/hypr
  };

  programs.home-manager.enable = true;
  programs.hyprland.enable = true;
}