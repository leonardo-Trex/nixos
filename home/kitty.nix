{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    # themeFile = "GruvboxMaterialDarkHard";

    shellIntegration.enableFishIntegration = true;

    font = {
      name = "IntoneMono Nerd Font";
      size = 18;
    };

    settings = {
      shell = "${pkgs.fish}/bin/fish";

      window_padding_width = 8;
      background_opacity = "0.85";
      confirm_os_window_close = 0;

      # Desativa o sino sonoro
      enable_audio_bell = false;

      cursor_shape = "beam";
      cursor_blink_interval = 0;

      # Histórico de rolagem
      scrollback_lines = 5000;

      copy_on_select = "yes";
    };

    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
      "ctrl+shift+t" = "new_tab_with_cwd";
    };
  };
}
