{ mkDerivation, base, Cabal, Cabal-syntax, lib, tree-diff, cabal-source }:
mkDerivation {
  pname = "Cabal-tree-diff";
  version = "3.14.0.0";
  src = "${cabal-source}/Cabal-tree-diff";
  libraryHaskellDepends = [ base Cabal Cabal-syntax tree-diff ];
  description = "QuickCheck instances for types in Cabal";
  license = "unknown";
}
