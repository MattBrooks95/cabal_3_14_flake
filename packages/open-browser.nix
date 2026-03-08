{ mkDerivation, base, lib, process, open-browser-source }:
mkDerivation {
  pname = "open-browser";
  version = "0.3.0.1";
  src = open-browser-source;
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [ base process ];
  homepage = "https://github.com/mpilgrem/open-browser";
  description = "Open a web browser from Haskell";
  license = lib.licenses.bsd3;
}
