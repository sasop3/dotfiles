{ pkgs, ... }:

{

  plugins.lsp = {
    enable = true;
    servers = {
      bashls.enable = true;
      clangd.enable = true;
      nixd.enable = true;
      nixd.settings.formatting.command = [ "nixfmt" ];
      ruff.enable = true;
      pyrefly.enable = true;
      tflint.enable = true;
      marksman.enable = true;
    };
    


  };



}
