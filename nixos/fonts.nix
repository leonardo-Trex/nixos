{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      # Escolha as fontes que preferir; aqui estão IntoneMono e SymbolsOnly como fallback
      nerd-fonts.intone-mono
      nerd-fonts.symbols-only
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [
          "IntoneMono Nerd Font"
          "Symbols Nerd Font Mono"
        ];
      };
    };
  };
}
