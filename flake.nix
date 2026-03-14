{
  description = "generic flake-parts flake with devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixcaps.url = "github:agustinmista/nixcaps";
    nixcaps.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;
      perSystem =
        { pkgs, ... }:
        {
          packages.ferris-sweep = inputs.nixcaps.lib.${pkgs.stdenv.hostPlatform.system}.mkQmkFirmware {
            src = ./ferris-sweep;
            keyboard = "ferris/sweep";
          };
          devShells.default = pkgs.mkShell {
            packages = with pkgs; [ ];
          };
        };
    };
}
