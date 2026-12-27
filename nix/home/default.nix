{
  system ? builtins.currentSystem,
}:

let
  pkgs = import ../pkgs { inherit system; };
in
pkgs.nixpkgs.buildEnv {
  name = "home";
  paths = [
    pkgs.nixpkgs.fd
    pkgs.nixpkgs.ripgrep

    pkgs.dotfiles.sdev
  ];
}
