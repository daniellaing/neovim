{
  modules.performance = {
    plugins.lz-n.enable = true;
    performance = {
      byteCompileLua = {
        enable = true;
        luaLib = true;
        nvimRuntime = true;
        plugins = true;
      };

      combinePlugins.enable = true;
    };
  };
}
