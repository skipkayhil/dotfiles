{
  crane,
  src,
  rev,
}:

let
  commonArgs = {
    src = crane.cleanCargoSource src;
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
