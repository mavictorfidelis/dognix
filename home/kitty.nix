{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    settings = {
      hide_window_decorations = "yes";
      window_padding_width = 8;
      confirm_os_window_close = 0;
      enable_audio_bell = "no";

      # tmux
      shell = "${pkgs.tmux}/bin/tmux new-session -A -s 0";
    };

    extraConfig = ''
      # Pass Ctrl+Shift+Left/Right to tmux
      map ctrl+shift+left
      map ctrl+shift+right
    '';
  };
}
