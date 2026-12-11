{ libs, pkgs, ... }:

{
  keymaps = [

    {
      mode = "n";
      key = "<S-f>";
      action = "<CMD>lua vim.lsp.buf.format()<CR>";
      options.desc = "Format code";
    }

    {
      mode = "n";
      key = "<C-s>";
      action = "<CMD>Telescope<CR>";
      options.desc = "launch telescope";
    }

  ];

}
