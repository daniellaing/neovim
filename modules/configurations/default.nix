{ config, ... }: {
  configurations.default = {
    imports = with config.modules; [
      # keep-sorted start
      performance
      ui
      # keep-sorted end
    ];
  };
}
