{ pkgs ? import <nixpkgs>,...}:
pkgs.stdenv.mkDerivation {
  pname = "insert-links-and-images";
  version = "0";
  src = ./.;
  buildPhase = ''
    make bin
  '';
  installPhase = ''
    mkdir -p $out
    cp -r bin $out/
  '';
}
