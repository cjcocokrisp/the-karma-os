{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    vim
    tmux
    btop
    go
    gcc
  ];

  programs.git = {
    enable = true;
    
    settings.user = {
      name = "Christopher Coco";
      email = "chriscoco1205@gmail.com";
    };

    settings.core.editor = "vim";
    
    settings.signing.format = "ssh";
  };

  services.flatpak.remotes = [
    {
      name = "flathub";
      location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
    }
  ];

  services.flatpak.packages = [
    "com.vscodium.codium"
  ];
}

