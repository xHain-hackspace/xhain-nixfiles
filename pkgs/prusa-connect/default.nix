{ runCommand, fetchurl }:

let
  version = "0.1.0-beta.2";
  binary = fetchurl {
    url = "https://github.com/prusa3d/prusa-connect/releases/download/v${version}/prusa_connect_amd64";
    sha256 = "e55093f1da8e4a6836f64d48562a92ed0a1401c382925007dd80913a996b677c";
  };
in
runCommand "prusa-connect-${version}" { } ''
  install -Dm755 ${binary} "$out/bin/prusa-connect"
''
