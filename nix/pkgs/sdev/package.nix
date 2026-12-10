{ crane, fetchFromGitHub }:

let
  rev = "4561255bdef27b9877481cee76a7fbd302810260";

  sdevSource = fetchFromGitHub {
    owner = "skipkayhil";
    repo = "sdev";
    rev = rev;
    hash = "sha256-oTGibX8Dv2C1/5d3fnQVXlFEZ9Uz9hnufWn0nZ8PP9M=";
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
