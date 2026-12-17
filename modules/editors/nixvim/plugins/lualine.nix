_: {
  plugins.lualine = {
    enable = true;

    settings = {
      options = {
        globalstatus = true;
        section_separators = "";
        component_separators = "";
      };

      sections = {
        lualine_a = [
          "mode"
        ];
        lualine_b = [
          "branch"
        ];
        lualine_c = [
          "filename"
          "diff"
        ];
        lualine_x = [
          "diagnostics"
          "filetype"
        ];
        lualine_y = [];
        lualine_z = [
          {
            __unkeyed-1 = "location";
          }
        ];
      };

      tabline = {
        lualine_a = [
          {
            __unkeyed-1 = "buffers";
            symbols.alternate_file = "";
          }
        ];
      };
    };
  };
}
