{ pkgs, ... }:
let
  # Browsers and Internet tools
  browserPkgs = with pkgs; [ brave firefox rclone ];
  # Messaging & Communication
  messagingPkgs = with pkgs; [ signal-desktop discord protonmail-desktop altus ];
  # Office & PDF Tools
  officePkgs = with pkgs; [
    ausweisapp
    calibre
    kdePackages.okular
    img2pdf
    pdftk
    libreoffice-fresh
    system-config-printer
  ];
  # Media tools and image management
  mediaPkgs = with pkgs; [ mpv imv digikam pavucontrol tidal-hifi asunder handbrake ];
  # System utilities and CLI tools
  cliPkgs = with pkgs; [ htop fastfetch unzip zip pmutils ];
  # Misc apps
  miscPkgs = with pkgs; [ ];

  # Combine everything
  allPackages = browserPkgs ++ messagingPkgs ++ officePkgs ++ mediaPkgs
    ++ cliPkgs ++ miscPkgs;

in {
  imports = [ ./kitty ./fish ./shikane ./git ./ssh ./thunar ./tmux ];

  programs = {
    fzf.enable = true;
    home-manager.enable = true;
  };

  home.packages = allPackages;
}
