{ inputs, pkgs, ... }:
{
programs.vicinae = {
  enable = true;
  
  settings = {
    close_on_focus_loss = true;
    search_files_in_root = true;
  };

  extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
      nix
    ];
};
}
