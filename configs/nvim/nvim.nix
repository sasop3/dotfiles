{ config, pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    imports = [
      ./config/options.nix
      ./config/keymaps.nix
      ./config/lsp.nix
    ];

    plugins = {
      lualine.enable = true;
      nvim-tree.enable = true;
    };
  };
}
