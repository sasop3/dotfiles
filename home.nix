{ config, pkgs,lib, ... }: {

  
  home = {
    username = "ali-a";
    homeDirectory = "/home/ali-a";
    stateVersion = "26.05";
    packages = with pkgs; [
        fastfetch
        btop
        nerd-fonts.symbols-only
    ];
  };


  imports = [
	./configs/vicinae/vicinae.nix
	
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
      updateflake = "nix flake update";
      updategit = "cp /etc/nixos/*.{nix,lock} ~/dotfiles/;cp -r /etc/nixos/configs ~/dotfiles/; git -C ~/dotfiles/ add .; git -C ~/dotfiles/ commit; git -C ~/dotfiles/ push origin main";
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
  Exec=vicinae server --open
  StartupNotify=false
  Terminal=false
'';





fonts.fontconfig.enable = true;

programs.fastfetch = {
	enable = true;
	settings = builtins.fromJSON (builtins.readFile ./configs/fastfetch/fastfetch.json);
};



programs.kitty = {
  enable = true;
  settings = {
	confirm_os_window_close = 0;
	dynamic_background_opacity = true;
	enable_audio_bell = false;
	mouse_hide_wait = "-1.0";
	window_padding_width = 0;
	background_opacity = "0.9"; 


	#font
	font_family = "JetBrainsMono Nerd Font";
	bold_font = "JetBrainsMono Nerd Font Mono Extra Bold";
	bold_italic_font = "JetBrainsMono Nerd Font Mono Extra Bold Italic";
  };
};

programs.zoxide = {
  enable = true;
  enableBashIntegration = true;
  enableZshIntegration = true;
  enableFishIntegration = true;
};

programs.alacritty = {
	enable = true;
	settings = {
		window = {
		dimensions = {
		columns = 104;
		lines = 27;
		};
	};
 	};
};


programs.ghostty = {
	enable = true;
	settings = {
		keybind = [
			"alt+r=new_split:right"
		];
		window-width = 127;
		window-height = 33;
		custom-shader-animation = true;
		background-blur = true;
		background-opacity = 0.7;
	};
};



#  programs.lookapp = {
#    enable = true;
#    theme = "kindle";
#    settings.close_on_unfocus = true;
#    settings.ai_enabled = false;
#  };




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
      ];
  };

}
