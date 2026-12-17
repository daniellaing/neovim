{ inputs, ... }: {
  options = { };

  config = {
    flake-file.inputs.nixvim = {
      url = "github:nix-community/nixvim";
    };

    perSystem = { system, ... }: {
      packages.neovim =
        (inputs.nixvim.lib.evalNixvim {
          inherit system;
          modules = [
            { nixpkgs.source = inputs.nixpkgs; }
          ];
        }).config.build.package;
    };
  };
}
