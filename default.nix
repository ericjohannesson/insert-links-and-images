{ pkgs ? import (
    builtins.fetchTarball {
      url    = "https://github.com/NixOS/nixpkgs/archive/refs/tags/26.05.tar.gz";
      sha256 = "sha256-md0zn0RnwNvPyASas1yG5YUuwQ4ALA6ucL50l0DvqCo=";
    }
  ) { }
}:
pkgs.stdenv.mkDerivation {
  pname = "insert-links-and-images";
  version = "1";
  src = ./.;
  buildInputs = with pkgs; [
    coreutils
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
