{ config, ... }: {
  configurations.default = {
    imports = with config.modules; [
      # keep-sorted start
      performance
      # keep-sorted end
    ];
  };
}
