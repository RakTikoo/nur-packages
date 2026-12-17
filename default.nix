# This file is used by NUR to import the packages in this repository.
# NUR calls it with the user's pkgs set; the default value only exists so
# the expressions can also be evaluated standalone during development.
{ pkgs ? import <nixpkgs> { } }:

{
  blockrandom = pkgs.callPackage ./pkgs/blockrandom { };
  kicad-preflight = pkgs.callPackage ./pkgs/kicad-preflight { };
  expiry-radar = pkgs.callPackage ./pkgs/expiry-radar { };
  ci-command-truth = pkgs.callPackage ./pkgs/ci-command-truth { };
  phantomdep-pr-gate = pkgs.callPackage ./pkgs/phantomdep-pr-gate { };
}
