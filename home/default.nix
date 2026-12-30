{ pkgs, ... }:

{
  imports = [
    ./vscode.nix
    ./fish.nix
    ./kitty.nix
    ./emacs.nix
    ./kakoune.nix
  ];

  home.username = "leon";
  home.homeDirectory = "/home/leon";
  home.stateVersion = "26.11"; # Ajuste para a sua versão

  home.packages = with pkgs; [
    nil
    azahar
    p7zip
    mpv
    keepassxc
    obs-studio
    wl-clipboard
    antigravity-cli
    localsend
    kdePackages.kdenlive
  ];

  programs.git = {
    enable = true;
    settings.user.name = "Leonardo";
    settings.user.email = "leo.mota404@gmail.com";
  };

  #programs.micro = {
  #  enable = true;
  #  settings = {
  #    colorscheme = "simple";
  #  };
  #};

  programs.home-manager.enable = true;
}
