{
  description = "RakTikoo's NUR repository: small single-purpose command-line tools";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
    in
    {
      legacyPackages = forAllSystems (
        system: import ./default.nix { pkgs = nixpkgs.legacyPackages.${system}; }
      );

      packages = forAllSystems (
        system:
        nixpkgs.lib.filterAttrs (
          _name: value: nixpkgs.lib.isDerivation value
        ) self.legacyPackages.${system}
      );
    };
}
