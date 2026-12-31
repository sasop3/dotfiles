{ config, pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    imports = [
      ./config/options.nix
      ./config/keymaps.nix
      ./config/lsp.nix
      ./config/git.nix
      ./config/cmp.nix
    ];

    plugins = {
      lualine.enable = true;
      nvim-tree.enable = true;
      bufferline.enable = true;
      trouble.enable = true;
      telescope.enable = true;
    };
  };
}
