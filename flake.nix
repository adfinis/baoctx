{
  description = "A CLI tool to manage context profiles for OpenBao";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        baoctx = pkgs.callPackage ./package.nix { };
        default = baoctx;
      });

      overlays.default = final: _prev: {
        baoctx = final.callPackage ./package.nix { };
      };
    };
}
