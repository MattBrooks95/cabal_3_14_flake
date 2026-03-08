{
  description = "older version of cabal that works with haskell language server";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=release-25.11";
  };
  outputs = { self, nixpkgs }:
  let system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    haskellPackages = pkgs.haskellPackages;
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
    cabal-tree-diff = haskellPackages.callPackage ./packages/cabal-tree-diff.nix {};
    cabal-tests = haskellPackages.callPackage ./packages/cabal-tests.nix {};
    cabal-described = haskellPackages.callPackage ./packages/cabal-described.nix {};
    cabal-quickcheck = haskellPackages.callPackage ./packages/cabal-quickcheck.nix {};
    cabal-install = haskellPackages.callPackage ./packages/cabal-install.nix ({
        Cabal-QuickCheck = cabal-quickcheck;
        Cabal-described = cabal-described;
        Cabal-tests = cabal-tests;
        Cabal-tree-diff = cabal-tree-diff;
      });
  in {
    packages.${system}.default = cabal-install;
  };
}
