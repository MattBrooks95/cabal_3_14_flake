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
    /*cabal2nixdeps = {
      mkDerivation, array, async, base, base16-bytestring, binary
      , bytestring, Cabal, Cabal-described, cabal-install-solver
      , Cabal-QuickCheck, Cabal-syntax, Cabal-tests, Cabal-tree-diff
      , containers, cryptohash-sha256, directory, echo, edit-distance
      , exceptions, filepath, hackage-security, HTTP, lib, lukko, mtl
      , network-uri, open-browser, parsec, pretty, pretty-show, process
      , QuickCheck, random, regex-base, regex-posix, resolv
      , safe-exceptions, semaphore-compat, stm, tagged, tar, tasty
      , tasty-expected-failure, tasty-golden, tasty-hunit
      , tasty-quickcheck, text, time, tree-diff, unix, zlib
      };*/
    cabal-syntax = haskellPackages.callPackage ./packages/cabal-syntax.nix {
      cabal-source = cabal-source;
    };
    cabal-library = haskellPackages.callPackage ./packages/cabal-library.nix {
      cabal-source = cabal-source;
      Cabal-syntax = cabal-syntax;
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
    });
  in {
    packages.${system}.default = cabal-install;
  };
}
