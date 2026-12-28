{ pkgs, config, ... }:

{
  home.packages = with pkgs; [
    nil
    nixfmt-rfc-style
  ];

  programs.kakoune = {
    enable = true;
    # defaultEditor = true; # descomente se quiser exportar EDITOR=kak

    # Plugins empacotados no nixpkgs
    plugins = with pkgs.kakounePlugins; [
      kakoune-lsp
      # kakoune-fzf
    ];

    config = {
      # colorScheme = "gruvbox-dark";
      tabStop = 4;
      indentWidth = 4;
      numberLines = {
        enable = true;
        relative = true;
        highlightCursor = true;
      };
      ui = {
        #assistant = "none"; # remove o Clippy
        enableMouse = true;
      };
    };

    # Qualquer configuração extra que o módulo não cobre nativamente
    extraConfig = ''
            # Destaca a coluna 80
            add-highlighter global/ column 80 default,rgb:3c3836

            face global Default rgb:ebdbb2,default
            face global BufferPadding default,default
            face global StatusLine default,default
            face global StatusLineMode default,default
            face global LineNumbers default,default
            face global LineNumberCursor default,default+b

            face global MenuBackground rgb:ebdbb2,rgb:3c3836
            face global MenuForeground rgb:282828,rgb:d79921+b
            face global MenuInfo rgb:a89984,rgb:3c3836
            face global Information rgb:ebdbb2,rgb:32302f
            eval %sh{kak-lsp}

            hook global WinSetOption filetype=nix %{
            lsp-enable-window
            lsp-auto-hover-enable

            # Formata o buffer automaticamente antes de salvar
            hook window BufWritePre .* lsp-formatting-sync
            }

          hook -once global WinCreate .* %{
          	source "%val{config}/modeline.kak"
      	}
    '';
  };

  xdg.configFile."kak-lsp/kak-lsp.toml".text = ''
    [language_server.nil]
    filetypes = ["nix"]
    roots = ["flake.nix", ".git"]
    command = "nil"

    [language_server.nil.settings.nil]
    formatting = { command = ["nixfmt"] }
  '';

  xdg.configFile."kak/modeline.kak".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/kakoune/modeline.kak";

}
