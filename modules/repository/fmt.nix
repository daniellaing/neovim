{ inputs, ... }: {
  flake-file.inputs.treefmt-nix = {
    url = "github:numtide/treefmt-nix";
  };

  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem = { config, ... }: {
    devShells.treefmt = config.treefmt.build.devShell;
    treefmt = {
      projectRootFile = "flake.nix";
      programs = {
        # keep-sorted start block=yes
        keep-sorted.enable = true;
        nixfmt.enable = true;
        stylua.enable = true;
        typos.enable = true;
        # keep-sorted end
      };
    };
  };
}
