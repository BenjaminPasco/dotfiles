{ pkgs, ... }:

{
  home.packages = [
  	pkgs.zellij
  ];
  home.file.".config/zellij/config.kdl".source = ../config/zellij/config.kdl;
  home.file.".config/zellij/layouts".source = ../config/zellij/layouts;
}
