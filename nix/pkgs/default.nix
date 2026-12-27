{
  system ? builtins.currentSystem,
}:

let
  inputs = import ../tamal { inherit system; };
  lock = builtins.fromJSON (builtins.readFile ../tamal/lock.json);
  nixpkgs = import inputs.nixpkgs {
    inherit system;
    config = { };
  };
in
{
  inherit nixpkgs;

  dotfiles.sdev = import ./sdev/package.nix {
    crane = import inputs.crane { pkgs = nixpkgs; };
    src = inputs.sdev;
    # Stamp sdev with the revision used to resolve its locked archive URL.
    rev = lock.i.sdev.fv;
  };
}
