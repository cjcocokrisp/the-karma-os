{ pkgs, ... }:

{
  home.packages = with pkgs; [
    steam
    retroarch
    temurin-bin-25
    protonup-qt
    wineWow64Packages.stable
    winetricks
    mangohud
  ];

  services.flatpak.remotes = [
    {
      name = "flathub";
      location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
    }
  ];

  services.flatpak.packages = [
    "org.prismlauncher.PrismLauncher"
  ];

}
