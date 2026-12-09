{ runCommand, fetchurl }:

let
  version = "0.1.0-beta.3";
  binary = fetchurl {
    url = "https://github.com/prusa3d/prusa-connect/releases/download/v${version}/prusa_connect_amd64";
    sha256 = "9621f41d3a526b2ea782eb33a6a4226d8b5a3330395daf7ac6c0134225fc0c52";
  };
in
runCommand "prusa-connect-${version}" { } ''
  install -Dm755 ${binary} "$out/bin/prusa-connect"
''
