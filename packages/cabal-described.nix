{ mkDerivation, base, Cabal, Cabal-syntax, containers, lib, pretty
, QuickCheck, rere, tasty, tasty-quickcheck, cabal-source
}:
mkDerivation {
  pname = "Cabal-described";
  version = "3.14.0.0";
  src = "${cabal-source}/Cabal-described";
  libraryHaskellDepends = [
    base Cabal Cabal-syntax containers pretty QuickCheck rere tasty
    tasty-quickcheck
  ];
  description = "Described functionality for types in Cabal";
  license = "unknown";
}
