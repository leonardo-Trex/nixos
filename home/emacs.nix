{ config, pkgs, ... }:

{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;

    extraPackages =
      epkgs: with epkgs; [
        # Aparência & UI
        doom-themes
        doom-modeline
        nerd-icons
        nerd-icons-dired
        dashboard

        # Edição modal & Undo
        meow
        undo-fu
        undo-fu-session

        # Completion & Navegação
        vertico
        orderless
        marginalia
        consult
        embark
        embark-consult
        corfu

        # Desenvolvimento, LSP & Formatação
        add-node-modules-path
        apheleia
        emmet-mode
        zig-mode
        magit
        vterm

        # Gramáticas Tree-sitter já compiladas pelo Nix
        (treesit-grammars.with-grammars (
          grammars: with grammars; [
            tree-sitter-go
            tree-sitter-gomod
            tree-sitter-javascript
            tree-sitter-typescript
            tree-sitter-tsx
            tree-sitter-html
            tree-sitter-css
            tree-sitter-json
          ]
        ))
      ];
  };

  # Dependências externas que o Emacs chama (Eglot, Apheleia, Consult, etc.)
  home.packages = with pkgs; [
    ripgrep
    fd
    git
    gopls
    zls

    clang-tools
    typescript
    typescript-language-server
    vscode-langservers-extracted
    prettier
  ];

  # Mantém ~/.dotfiles/emacs editável sem precisar rodar rebuild
  xdg.configFile."emacs".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/emacs";

  # Daemon do Emacs em segundo plano para abrir com emacsclient
  services.emacs = {
    enable = true;
    client.enable = true;
    extraOptions = [
      "--init-directory=${config.xdg.configHome}/emacs"
    ];
  };
}
