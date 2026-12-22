{
  description = "insert links and images";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
  };

  outputs = inputs: 

  let mypkgs =
    builtins.mapAttrs (system: pkgs: {
        coreutils = pkgs.coreutils;
        gnused = pkgs.gnused;
        insert-links-and-images = pkgs.callPackage ./default.nix { };
    }) inputs.nixpkgs.legacyPackages;
  in


  {
    packages = builtins.mapAttrs (system: pkgs: {
      default = pkgs.symlinkJoin {
        name = "insert-links-and-images";
        paths = with mypkgs.${system}; [
          coreutils
          gnused
          insert-links-and-images
        ];
      };
    }) inputs.nixpkgs.legacyPackages;

  };
}
