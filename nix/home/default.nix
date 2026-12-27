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

  # tools for bin/home
  passthru.tools = pkgs.nixpkgs.buildEnv {
    name = "home-tools";
    paths = with pkgs.nixpkgs; [
      nixfmt
      nixtamal
    ];
  };
}
