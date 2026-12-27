{ lib, pkgs, ... }:

{
  # X11 / Wayland
  services.xserver = {
    enable = true;

    # XFCE
    #desktopManager.xfce.enable = true;

    windowManager.i3 = {
      enable = true;
      package = pkgs.i3;
    };
  };

  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  services.xserver.displayManager.setupCommands = ''
    echo "Xcursor.theme: Breeze_Light" | ${pkgs.xorg.xrdb}/bin/xrdb -merge
    echo "Xcursor.size: 24" | ${pkgs.xorg.xrdb}/bin/xrdb -merge
  '';

  # KDE Plasma
  services.desktopManager.plasma6.enable = true;

  # Niri
  programs.niri.enable = true;

  # dconf
  programs.dconf.enable = true;

  # Printing
  services.printing.enable = true;
}
