# Cabal Version v3.14
Cabal v3.16 doesn't seem to work with the Haskell Language Server package in stable nixpkgs 25.11. HLS was giving an error about "not able to parse the output of cabal" when I was using cabal-install version 3.16

I wrote this flake because Cabal v3.14 wasn't available in nixpkgs.

It builds and `$ cabal --version` succeeds, though that isn't saying much.

The intention is to be able to use this flake as an alternative to the 'haskellPackages.cabal-install' package, so that HLS can work.
