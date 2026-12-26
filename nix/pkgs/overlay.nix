final: prev:
let
  # rustOverlaySrc = final.fetchFromGitHub {
  #   owner = "oxalica";
  #   repo = "rust-overlay";
  #   rev = "0e754f122e4ba67a11066ca5e6c469e421a083cc";
  #   hash = "sha256-YDaJSc5ZB3oIet8ib5qS0VUgVzPXY9R96CQ+pA+VtP0=";
  # };
  #
  # pkgsWithRust = prev.extend (import rustOverlaySrc);

  craneSrc = final.fetchFromGitHub {
    owner = "ipetkov";
    repo = "crane";
    rev = "v0.24.0";
    hash = "sha256-lWhBbBvC05/xwivKBBiM2YNizpmgqCgyOIzomvRuwxs=";
  };

  crane = import craneSrc { pkgs = final; };
  # crane =
  #   (import craneSrc {
  #     pkgs = pkgsWithRust;
  #   }).overrideToolchain
  #     (p: p.rust-bin.stable."1.100.0".minimal);
in
{
  sdev = final.callPackage ./sdev/package.nix { inherit crane; };
}
