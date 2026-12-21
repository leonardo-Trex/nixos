{ pkgs, ... }:

{
  programs.vscode = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide        # Suporte a sintaxe e LSP do Nix
        golang.go                 # Go
        redhat.java               # Java
        esbenp.prettier-vscode    # Formatter
        ms-vscode-remote.remote-containers # Dev Containers]
	pkief.material-icon-theme
      ];

      userSettings = {
        "editor.fontFamily" = "'IntoneMono Nerd Font', 'Symbols Nerd Font Mono', monospace";
        "editor.fontLigatures" = true;
        "terminal.integrated.fontFamily" = "'IntoneMono Nerd Font', 'Symbols Nerd Font Mono'";
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nil";
      };
    };
  };
}
