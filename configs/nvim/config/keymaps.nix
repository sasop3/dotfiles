{libs,pkgs, ...}:

{
  keymaps = [
    {
      key = "<C-c>";
      action = "<CMD>qa!<CR>";
      options.desc = "Quit nvim";
    }

    {
      mode = "n";
      key = "<S-f>";
      action = "<CMD>lua vim.lsp.buf.format()<CR>";
      options.desc = "Format code";
    }
  ];

}
