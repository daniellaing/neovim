{
  modules.ui = { lib, ... }: {
    plugins.lualine = {
      enable = true;
      lazyLoad.settings.event = "DeferredUIEnter";
      settings.sections = {
        lualine_c = [
          "diagnostics"
          "filetype"
          "filename"
        ];
        lualine_x = [
          "diff"
        ];
        lualine_y = [
          "progress"
          "location"
        ];
        lualine_z = [ { __unkeyed-1 = lib.nixvim.mkRaw ''function() return os.date("%H:%M:%S") end''; } ];
      };
    };
  };
}
