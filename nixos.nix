# NixOS module. Installs the cursor for all users and sets the session variables.
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.theDotCursor;
in
{
  options.programs.theDotCursor = {
    enable = lib.mkEnableOption "the TheDot cursor theme for all users";

    size = lib.mkOption {
      type = lib.types.ints.positive;
      default = 24;
      description = "Cursor size in pixels.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ (pkgs.callPackage ./package.nix { }) ];

    environment.sessionVariables = {
      XCURSOR_THEME = "TheDot-Dark";
      XCURSOR_SIZE = toString cfg.size;
    };
  };
}
