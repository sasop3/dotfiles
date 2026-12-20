{
  config,
  pkgs,
  lib,
  ...
}:
{

  home = {
    username = "ali-a";
    homeDirectory = "/home/ali-a";
    stateVersion = "27.05";
    packages = with pkgs; [
      fastfetch
      btop
      nerd-fonts.symbols-only
    ];
  };

  imports = [
    ./configs/vicinae/vicinae.nix
    ./configs/fastfetch/fastfetch.nix
    ./configs/nvim/nvim.nix
    ./configs/mangohud/mangohud.nix
    ./configs/alacritty/alacritty.nix
  ];

  programs.zsh = {
    enable = true;

    shellAliases = {
      vim = "nvim";
      rebuild = "sudo nixos-rebuild switch";
      hrebuild = "home-manager switch";
      cls = "clear";
      edithome = "sudoedit /etc/nixos/home.nix";
      editconfig = "sudoedit /etc/nixos/configuration.nix";
      editflake = "sudoedit /etc/nixos/flake.nix";
      editdots = "yazi /etc/nixos/configs/";
      updateflake = "nix flake update";
      updategit = "cp !(hardware-configuration.nix) /etc/nixos/*.{nix,lock} ~/dotfiles/;cp -r /etc/nixos/configs ~/dotfiles/;git -C ~/dotfiles/ add .; git -C ~/dotfiles/ commit; git -C ~/dotfiles/ push origin main;
      sudo ln -fs ~/dotfiles/.git /etc/nixos/.git";

      e = "exit";
      lofi = "mpv --no-video -volume 50 'https://www.youtube.com/watch?v=rFZHOHl-L8A'";
      ipv4 = "curl -4 ifconfig.me";
      ipv6 = "curl -6 ifconfig.me";
    };

    #bashrcExtra
    initContent = ''
      if [[ $- == *i* ]]; then
        fastfetch
        EDITOR="nvim"
        SUDO_EDIT="nvim"
        export PATH="$HOME/go/bin:$PATH"
        export HOME_MANAGER_CONFIG="/etc/nixos/home.nix"
      fi

    '';
  };

  xdg.configFile."autostart/vicinae.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Vicinae
    Exec=vicinae server
    StartupNotify=false
    Terminal=false
  '';

  fonts.fontconfig.enable = true;

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
  };

}
