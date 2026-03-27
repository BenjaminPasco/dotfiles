{ inputs, pkgs, ... }:

let
  userConfig = import ../flakes/user.nix;
  pkgs-stable = import inputs.nixpkgs-stable { system = "aarch64-darwin"; config.allowUnfree = true; };
  inherit (userConfig) username;
in
{
  home.stateVersion = "25.05";
  home.username = username;
  home.homeDirectory = "/Users/${username}";
  home.sessionVariables = {
  	PAGER = "less";
  	CLICOLOR = 1;
  	EDITOR = "vim";
  };

  imports = [
    # ../programs/aerospace.nix
    # ../programs/alacritty.nix
    ../programs/bat.nix
    # ../programs/fzf.nix
    # ../programs/ghostty.nix
    ../programs/git.nix
    # ../programs/helix.nix
    # ../programs/mpd.nix
    # ../programs/rmpc.nix
    ../programs/starship.nix
    ../programs/yazi.nix
    ../programs/zellij.nix
    ../programs/kitty.nix
    ../programs/zsh.nix
  ];
  
  home.packages = [
  	pkgs.fd
  	pkgs.curl
  	pkgs.less
  	pkgs.ripgrep
    # pkgs.bash
    pkgs.bashFHS
    pkgs.jq
    pkgs.eza
  	# pkgs.raycast
  	# pkgs.fontconfig
    # pkgs.whatsapp-for-mac
    pkgs.gnugrep
    pkgs.uutils-coreutils-noprefix
    pkgs.nodejs_24
    pkgs.prettier
    pkgs.typescript-language-server
    pkgs.vscode-langservers-extracted
    pkgs.angular-language-server
    pkgs-stable.tailwindcss-language-server
  ];

  home.file.".inputrc".source = ../config/.inputrc;
}
