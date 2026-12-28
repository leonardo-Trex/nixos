{
  pkgs,
  lib,
  config,
  ...
}:

{

  programs.eza = {
    enable = true;
    enableFishIntegration = true;
    icons = "auto";
    git = true;
  };

  programs.bat = {
    enable = true;
  };

  programs.fish = {
    enable = true;

    # Remove a mensagem de boas-vindas padrão do Fish
    interactiveShellInit = ''
      set fish_greeting
    '';

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -lh --icons --git --group-directories-first";
      la = "eza -lha --icons --git --group-directories-first";
      lt = "eza --tree --level=2 --icons";

      cat = "bat";

      gs = "git status";
      nrs = "sudo nixos-rebuild switch --flake .#nixos";
    };
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    # Configuração declarativa (vira ~/.config/starship.toml automaticamente)
    settings = lib.recursiveUpdate (lib.importTOML ../dotfiles/starship-nerd.toml) {
      add_newline = false;
      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
      directory = {
        truncation_length = 3;
      };
      nix_shell = {
        impure_msg = "";
        format = "via [$symbol($name)]($style) ";
      };
    };
  };
}
