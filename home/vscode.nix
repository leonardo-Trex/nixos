{ pkgs, ... }:

{
  programs.vscode = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide # Suporte a sintaxe e LSP do Nix
        golang.go # Go
        vscjava.vscode-java-pack
        esbenp.prettier-vscode # Formatter
        ms-vscode-remote.remote-containers # Dev Containers]
        pkief.material-icon-theme
      ];

      userSettings = {
        "editor.fontFamily" = "'IntoneMono Nerd Font', 'Symbols Nerd Font Mono', monospace";
        "editor.fontLigatures" = true;
        "terminal.integrated.fontFamily" = "'IntoneMono Nerd Font', 'Symbols Nerd Font Mono'";
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nil";

        # Força a extensão Java a usar o JDK do Nixpkgs em vez do JRE embutido
        "java.jdt.ls.java.home" = "${pkgs.jdk25}";
      };
    };
  };
}
