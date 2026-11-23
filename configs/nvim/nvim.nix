{ config, pkgs, lib, ... }:

{
  programs.nixvim = {
      enable = true;
      defaultEditor = true;

      imports = [
	./config/options.nix
      ];



      plugins = {
        lualine.enable = true;
	nvim-tree.enable = true;
      };
  };
}
