{
  config,
  inputs,
  lib,
  ...
}:
let
  nixvimLib = inputs.nixvim.lib.nixvim.modules;
in
{
  options = {
    configurations = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.deferredModule;
      description = "Set of neovim configurations";
      apply = lib.mapAttrs (
        name: module: {
          key = "configuration:${name}";
          imports = [ module ];
        }
      );
    };

    modules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.deferredModule;
      description = "Set of reusable neovim configuration modules";
      apply = lib.mapAttrs (
        name: module: {
          key = "modules:${name}";
          imports = [ module ];
        }
      );
    };
  };

  config = {
    flake-file.inputs.nixvim = {
      url = "github:nix-community/nixvim";
    };

    perSystem =
      { system, ... }:
      let
        mkConfigsWith =
          f:
          lib.mapAttrs (
            name: cfg:
            f {
              inherit system;
              modules = [
                cfg
                { nixpkgs.source = inputs.nixpkgs; }
              ];
            }
          ) config.configurations;
      in
      {
        packages = mkConfigsWith nixvimLib.buildNixvimWith;
        checks = mkConfigsWith nixvimLib.testNixvimWith;
      };
  };
}
