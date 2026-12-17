# nur-packages — RakTikoo's NUR repository (prepared, not yet submitted)

Packages for the [Nix User Repository (NUR)](https://github.com/nix-community/NUR),
so the tools can be installed as `nur.repos.raktikoo.<name>` once this
repository is registered with NUR.

| Attribute | Tool | Version |
|---|---|---|
| `blockrandom` | Seeded permuted-block randomization lists for small clinical trials | 0.1.0 |
| `kicad-preflight` | Pre-order checks for KiCad PCB projects | 0.7.1 |
| `expiry-radar` | Find expiring certificates, JWTs and hardcoded valid-until dates in a repo | 0.3.1 |
| `ci-command-truth` | Verify every `run:` command in GitHub workflows actually exists | 0.4.1 |
| `phantomdep-pr-gate` | Audit PR-added dependencies for phantom packages and typosquats (command: `phantomdep`) | 0.3.1 |

The expressions in `pkgs/` are the same ones verified for the nixpkgs
submissions (they build from the PyPI sdists, standard library only) and
shipped as flakes in each tool's own repository. The only difference from
the nixpkgs versions: no `meta.maintainers` entry, because that attribute
resolves against nixpkgs' maintainer list, which does not carry a
`RakTikoo` entry yet.

Layout follows NUR's documented shape: a top-level `default.nix` returning
`{ pkgs }: { … }` with one `pkgs.callPackage` per tool, plus a `flake.nix`
exposing the same set as `legacyPackages`/`packages`.

Status: prepared locally on 2026-12-17 and evaluation-tested; the
repository has not been created on GitHub and no registration PR has been
opened. See `SUBMITTING.md` for the exact submission steps.
