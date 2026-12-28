{ crossenv, libusbp }:

crossenv.make_derivation rec {
  name = "p-load-${version}";

  version = "2.5.0";

  src = crossenv.nixpkgs.fetchurl {
    url = "https://github.com/pololu/p-load/archive/${version}.tar.gz";
    hash = "sha256-1FHyCZb76aXxp/9FY+WsLXpYG5FvI5q+yEBbw7lDC4c=";
  };

  builder = ./builder.sh;

  cross_inputs = [ libusbp ];
}
