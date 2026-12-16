{ inputs, ... }: {
  flake-file.inputs = {
    flake-file = {
      url = "github:denful/flake-file";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
  };

  imports = with inputs.flake-file.flakeModules; [
    default
    auto-follow
    import-tree
    dendritic
  ];
}
