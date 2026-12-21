{ config, pkgs, ... }:

{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
  };

  # Opção B: Editável sem rebuild (descomente se preferir editar o init.el direto)
  xdg.configFile."emacs".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/emacs";

  # Opcional: ativa o daemon do Emacs em segundo plano para abrir com emacsclient
  services.emacs = {
    enable = true;
    client.enable = true;
  };
}
