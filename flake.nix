{
  description = "TheDot Dark cursor theme, packaged for NixOS";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        thedot-cursors = pkgs.callPackage ./package.nix { };
        default = thedot-cursors;
      });

      overlays.default = final: prev: {
        thedot-cursors = final.callPackage ./package.nix { };
      };

      homeManagerModules = {
        default = ./module.nix;
        thedot-cursors = ./module.nix;
      };

      nixosModules = {
        default = ./nixos.nix;
        thedot-cursors = ./nixos.nix;
      };

      formatter = forAllSystems (pkgs: pkgs.nixpkgs-fmt);
    };
}
