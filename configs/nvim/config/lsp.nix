{ pkgs, ... }:

{
  extraPackages = with pkgs; [ jdk21 ];

  plugins.lsp = {
    enable = true;
    servers = {
      bashls.enable = true;
      clangd.enable = true;
      nixd.enable = true;
      ruff.enable = true;
      pyrefly.enable = true;
      tflint.enable = true;
      marksman.enable = true;
      jdtls.enable = true;
    };

  };

}
