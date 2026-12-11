{ crane, fetchFromGitHub }:

let
  rev = "0eef0ef6d3cc09703ea8c388c0731309988ced9f";

  sdevSource = fetchFromGitHub {
    owner = "skipkayhil";
    repo = "sdev";
    rev = rev;
    hash = "sha256-P6DNNEUxAMWlfu+212GdW4Jefo1xYX2LKG6MiScuzYE=";
  };

  commonArgs = {
    src = crane.cleanCargoSource sdevSource;
    strictDeps = true;
  };
in
crane.buildPackage (
  commonArgs
  // {
    cargoArtifacts = crane.buildDepsOnly commonArgs;

    SDEV_VCS_REVISION = rev;
  }
)
