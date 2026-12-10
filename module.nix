# Home Manager module. Sets the cursor for GTK apps, Wayland and X11 clients.
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.theDotCursor;
in
{
  options.programs.theDotCursor = {
    enable = lib.mkEnableOption "the TheDot cursor theme";

    name = lib.mkOption {
      type = lib.types.str;
      default = "TheDot-Dark";
      description = "Cursor theme name.";
    };

    size = lib.mkOption {
      type = lib.types.ints.positive;
      default = 24;
      description = "Cursor size in pixels.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.pointerCursor = {
      enable = true;
      package = pkgs.callPackage ./package.nix { };
      name = cfg.name;
      size = cfg.size;
      gtk.enable = true;
      x11.enable = true;
    };
  };
}
