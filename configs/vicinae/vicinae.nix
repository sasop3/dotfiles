{ inputs, pkgs, ... }:
{
  programs.vicinae = {
    enable = true;

    settings = {
      close_on_focus_loss = true;
      search_files_in_root = true;
      compact_mode = true;
      escape_key_behavior = "close_window";
    };

    extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
      nix
      zed-recents
      process-manager
      timer
    ];
  };
}
