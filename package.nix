# TheDot Dark cursor theme, installed as share/icons/TheDot-Dark.
{ lib, stdenv }:

stdenv.mkDerivation {
  pname = "thedot-cursors";
  version = "1.0";

  src = ./TheDot-Dark;

  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons
    cp -a . $out/share/icons/TheDot-Dark

    runHook postInstall
  '';

  meta = {
    description = "TheDot Dark cursor theme";
    platforms = lib.platforms.all;
  };
}
