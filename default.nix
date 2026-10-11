{ pkgs ? import (
    builtins.fetchTarball
      "https://github.com/NixOS/nixpkgs/archive/refs/tags/26.05.tar.gz"
  ) { }
}:
pkgs.stdenv.mkDerivation {
  pname = "insert-links-and-images";
  version = "1";
  src = ./.;
  buildInputs = with pkgs; [
    coreutils
    bash
    gnused
  ];
  buildPhase = ''
    make bin
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp bin/* $out/bin/
  '';
}
