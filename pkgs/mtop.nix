# mtop: Apple Silicon performance monitor (CPU/GPU/ANE power, memory).
# Not in nixpkgs or homebrew-core (upstream ships only a third-party tap with a
# prebuilt binary), so build it from the tagged source. Run with `sudo mtop`.
{ lib, rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
  pname = "mtop";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "jepeake";
    repo = "mtop";
    rev = "v${version}";
    hash = "sha256-Yx5FSr11leEr3GwZ9dBXDmemf77pBMPnSV9TIvA8zE4=";
  };

  cargoLock.lockFile = "${src}/Cargo.lock";

  meta = {
    description = "Terminal-based performance monitor for Apple Silicon";
    homepage = "https://github.com/jepeake/mtop";
    license = lib.licenses.mit;
    platforms = lib.platforms.darwin;
    mainProgram = "mtop";
  };
}
