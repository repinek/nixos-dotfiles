_: {
  keymaps = [
    # Disable arrow keys in Normal mode
    {
      mode = "n";
      key = "<Up>";
      action = "<Nop>";
      options.desc = "Disable Up Arrow";
    }
    {
      mode = "n";
      key = "<Down>";
      action = "<Nop>";
      options.desc = "Disable Down Arrow";
    }
    {
      mode = "n";
      key = "<Left>";
      action = "<Nop>";
      options.desc = "Disable Left Arrow";
    }
    {
      mode = "n";
      key = "<Right>";
      action = "<Nop>";
      options.desc = "Disable Right Arrow";
    }

    # Cycle buffers on Tab and Shift-Tab
    {
      mode = "n";
      key = "<Tab>";
      action = "<Cmd>bnext<CR>";
      options.desc = "Next buffer";
    }
    {
      mode = "n";
      key = "<S-Tab>";
      action = "<Cmd>bprevious<CR>";
      options.desc = "Previous buffer";
    }
  ];
}
