/**
  readeck executable
*/

{
  stdenv,
  fetchurl,
  lib,
  ...
}:

stdenv.mkDerivation {
  pname = "readeck";
  version = "0.21.6";

  src = fetchurl {
    url = "https://codeberg.org/readeck/readeck/releases/download/0.21.6/readeck-0.21.6-linux-amd64";
    hash = "sha256-fdkUMrX2V8iiiRpdlnS91EKws39XaHB3Zn0zqsK4ed8=";
  };

  phases = [ "installPhase" ];

  installPhase = ''
    mkdir -p $out/bin
    cp $src $out/bin/readeck
    chmod +x $out/bin/readeck
  '';
}
