{ ... }:

{
  imports = [
    # Hardware conf
    ./hardware-configuration.nix

    # Modules
    ./modules/boot.nix
    ./modules/nix.nix
    ./modules/networking.nix
    ./modules/locale.nix
    ./modules/desktop.nix
    ./modules/audio.nix
    ./modules/audio-filters.nix
    ./modules/hardware.nix
    ./modules/graphics.nix
    ./modules/theming.nix
    ./modules/polkit.nix
    ./modules/users.nix
    ./modules/home-manager.nix
    ./modules/programs.nix
    ./modules/packages.nix
    ./modules/flatpak.nix
    ./modules/dev-modules.nix
    ./modules/display-manager.nix
    ./modules/ld.nix
    ./modules/haskell.nix
  ];

  # environment bin paths
  environment.localBinInPath = true;
  environment.sessionVariables.PATH = [
    "/usr/local/bin"
  ];

  # java variables
  environment.sessionVariables._JAVA_AWT_WM_NONREPARENTING = "1";
  
  # Do not change this after the first install.
  system.stateVersion = "26.05";
}
