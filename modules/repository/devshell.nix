{ inputs, ... }: {
  flake-file.inputs.devshell = {
    url = "github:numtide/devshell";
  };

  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    {
      config,
      lib,
      ...
    }:
    {
      devshells.default = {
        devshell.startup.pre-commit.text = config.pre-commit.installationScript;

        devshell.packages = [
          config.formatter
          config.pre-commit.settings.package
        ];

        commands = [
          {
            name = "format";
            help = "Format the entire codebase";
            command = lib.getExe config.formatter;
          }
        ];
      };
    };
}
