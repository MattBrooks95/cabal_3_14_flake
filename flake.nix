{
  description = "older version of cabal that works with haskell language server";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=release-25.11";
  };
  outputs = { self, nixpkgs }:
  let system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    haskellPackages = pkgs.haskellPackages;
    cabal-source = pkgs.fetchFromGitHub {
      owner = "haskell";
      repo  = "cabal";
      tag   = "Cabal-v3.14.2.0";
      hash  = "sha256-0hUwkTYaW2grVTJU9VJtY7iBbbWBsOrCPHkMEy0hKUM=";
    };
    open-browser-source = pkgs.fetchFromGitHub {
      owner = "mpilgrem";
      repo  = "open-browser";
      tag   = "v0.3.0.1";
      hash  = "sha256-ITk0C2mhZ9vSmdWDUpSIX3Ioj1h074agFkk7ZniyPy0=";
    };
    open-browser = haskellPackages.callPackage ./packages/open-browser.nix {
      open-browser-source = open-browser-source;
    };
    cabal-syntax = haskellPackages.callPackage ./packages/cabal-syntax.nix {
      cabal-source = cabal-source;
    };
    cabal-library = haskellPackages.callPackage ./packages/cabal-library.nix {
      cabal-source = cabal-source;
      Cabal-syntax = cabal-syntax;
    };
    hackage-security-source = pkgs.fetchFromGitHub {
      owner = "haskell";
      repo  = "hackage-security";
      tag   = "hackage-security/v0.6.3.2";
      hash  = "sha256-cJUOMOmaATYq+w6DA/FKMAiMPuWRXgqkoN9gE+22y7g=";
    };
    hackage-security = haskellPackages.callPackage ./packages/hackage-security.nix {
      Cabal = cabal-library;
      Cabal-syntax = cabal-syntax;
      hackage-security-source = hackage-security-source;
    };
    cabal-install-solver = haskellPackages.callPackage ./packages/cabal-install-solver.nix {
      cabal-source = cabal-source;
      Cabal = cabal-library;
      Cabal-syntax = cabal-syntax;
    };
    cabal-tree-diff = haskellPackages.callPackage ./packages/cabal-tree-diff.nix {
      cabal-source = cabal-source;
      Cabal = cabal-library;
      Cabal-syntax = cabal-syntax;
    };
    cabal-described = haskellPackages.callPackage ./packages/cabal-described.nix {
      cabal-source = cabal-source;
      Cabal = cabal-library;
      Cabal-syntax = cabal-syntax;
    };
    cabal-quickcheck = haskellPackages.callPackage ./packages/cabal-quickcheck.nix {
      cabal-source = cabal-source;
      Cabal = cabal-library;
      Cabal-syntax = cabal-syntax;
    };
    cabal-tests = haskellPackages.callPackage ./packages/cabal-tests.nix {
      cabal-source = cabal-source;
      Cabal-syntax = cabal-syntax;
      Cabal = cabal-library;
      Cabal-described = cabal-described;
      Cabal-QuickCheck = cabal-quickcheck;
    };
    # cabal-install = haskellPackages.callPackage ./packages/cabal-install.nix {};
    cabal-install = haskellPackages.callPackage ./packages/cabal-install.nix ({
      cabal-source = cabal-source;
      Cabal-syntax = cabal-syntax;
      Cabal = cabal-library;
      cabal-install-solver = cabal-install-solver;
      Cabal-QuickCheck = cabal-quickcheck;
      Cabal-described = cabal-described;
      Cabal-tests = cabal-tests;
      Cabal-tree-diff = cabal-tree-diff;
      open-browser = open-browser;
      hackage-security = hackage-security;
    });
  in {
    packages.${system}.default = cabal-install;
  };
}
