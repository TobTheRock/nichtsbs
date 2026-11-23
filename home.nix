{ config, lib, ... }: {
  imports = [
    ./variables.nix

    ./home/dev
    ./home/programs
    ./home/scripts
    ./home/system

  ];

  stylix.enableReleaseChecks = false;
  # ponytail: home-manager dropped programs.wayprompt, stylix still sets it; remove once stylix catches up
  stylix.targets.wayprompt.enable = false;

  home = {
    inherit (config.var) username;
    inherit (config.var) homeDirectory;
    #sessionVariables.NIXOS_OZONE_WL = "1";
    # used by the hyprland module (default profile pic path)
    file.".face.icon" = { source = ./profile_picture.png; };
  };

  gtk.gtk4.theme = lib.mkForce null;

  home.stateVersion = "24.05";
}
