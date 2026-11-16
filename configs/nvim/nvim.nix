{ config, pkgs, lib, ... }:

{
  programs.neovim = {
      enable = true;
      defaultEditor = true;
      
      initLua = ''
	vim.wo.number = true

      '';

      plugins = with pkgs.vimPlugins; [
            onedark-nvim
	    nerdtree
	    comment-nvim
	    lualine-nvim
	    nvim-treesitter
      ];
  };
}
