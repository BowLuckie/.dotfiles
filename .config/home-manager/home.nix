{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
in
{
  home.username = "bowluckie";
  home.homeDirectory = "/home/bowluckie";
  home.stateVersion = "25.11";

  xdg.configFile = {
    "ghostty".source = link ".config/ghostty";
    "btop".source = link ".config/btop";
    "fastfetch".source = link ".config/fastfetch";
    "waybar".source = link ".config/waybar";
    "nvim".source = link ".config/nvim";
    "hypr".source = link ".config/hypr";
    "rofi".source = link ".config/rofi";
    "swayosd".source = link ".config/swayosd";
    "mako".source = link ".config/mako";
  };

  home.file = {
    ".zshrc".source = link ".zshrc";
    ".tmux.conf".source = link ".tmux.conf";
    ".clang-format".source = link ".clang-format";
    ".clang-tidy".source = link ".clang-tidy";
    ".local/bin/dot-move".source = link ".local/bin/dot-move";
    "Pictures/wallpapers".source = link "Pictures/wallpapers";
  };

  programs.home-manager.enable = true;
}
