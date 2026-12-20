{ lib, pkgs, ... }:

lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
  services.beeper.enable = true;

  home.packages = [
    pkgs.bubblewrap
  ];
}
