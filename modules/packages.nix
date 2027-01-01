{ pkgs, inputs, ... }:

let
  python3 = import ./python.nix {
    inherit pkgs;
  };
in
{
  environment.systemPackages = with pkgs; [
    vim
    vis
    wget
    pipewire
    pulseaudio
    alsa-lib
    #(discord.override {
    #  withVencord = true;
    #})
    vesktop
    fastfetch
    #gearlever
    pciutils
    libreoffice
    easyeffects
    gpu-screen-recorder
    gpu-screen-recorder-gtk
    rnnoise-plugin
    htop
    xwayland-satellite
    wineWow64Packages.stable
    winetricks
    wineWow64Packages.waylandFull
    papirus-icon-theme
    gimp
    noctalia
    nwg-look
    lxappearance
    gnome-themes-extra
    adwaita-icon-theme
    adw-gtk3
    wl-clipboard
    kitty
    vlc
    mpv
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    librewolf
    thunar
    pavucontrol
    obs-cmd
    python3Packages.websocket-client
    procps
    xdg-utils
    #proton-vpn
    protonplus
    #mission-center
    pcsx2
    imv
    netflix
    zapzap
    qalculate-gtk
    ffmpegthumbnailer
    ffmpeg-headless
    prismlauncher
    adwsteamgtk
    steamcmd
    helix
    lf
    yazi
    zip
    unzip
    pipewire.jack
    xdg-utils
    yt-dlp
    ffmpeg
    jq
    tmux
    qemu
    gparted
    rar
    unrar  
    xfce4-whiskermenu-plugin
    lutris
    faugus-launcher
    mangohud
    goverlay

    #i3
    i3status
    i3lock
    rofi
    polybar
    picom
    dunst
    feh
    xss-lock

    # DEV
    git
    gcc
    cdecl
    binutils
    gnumake
    cmake
    ninja
    meson
    pkg-config
    jdk25
    jdk17
    python3
    nodejs
    gradle
    intellij-idea
    vscodium
    sfml

    # DOTNET
    dotnet-sdk_10

    # LIBS
    libpulseaudio
    libqalculate
    libxkbcommon
    libxcb
    readline
    raylib
    libGL
    libGLU
    libx11
    libxcursor
    libxrandr
    libxinerama
    libxi
    libxext
    libxfixes
    libsodium

    # KDE Packages
    kdePackages.dolphin
    kdePackages.kio-extras
    kdePackages.breeze-icons
    kdePackages.breeze.qt5
    kdePackages.okular
    kdePackages.breeze
    kdePackages.kate
    kdePackages.ark
    kdePackages.ffmpegthumbs
    kdePackages.kio-extras
    kdePackages.kdenlive

    # Wine
    wineWow64Packages.stable
    winetricks
  ];

  environment.pathsToLink = [ "/include" "/lib/pkgconfig" "/share/pkgconfig" ];

  environment.variables.PKG_CONFIG_PATH = "/run/current-system/sw/lib/pkgconfig:/run/current-system/sw/share/pkgconfig";
}
