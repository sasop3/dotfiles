{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json";
      logo = {
        color = { };
      };
      modules = [
        "title"
        "separator"
        "os"
        "host"
        "kernel"
        "uptime"
        "packages"
        "shell"
        {
          type = "display";
          key = "Display";
        }
        "de"
        {
          type = "icons";
          format = "{1}";
        }
        "font"
        "terminal"
        "terminalfont"
        "cpu"
        "gpu"
        "memory"
        "swap"
        {
          type = "disk";
          key = "Disk 1";
          format = "{size-used} / {size-total} ({size-percentage})";
          folders = "/";
        }
        {
          type = "disk";
          key = "Disk 2";
          format = "{size-used} / {size-total} ({size-percentage})";
          folders = "/mnt/Data";
        }
        {
          type = "disk";
          key = "Disk 3";
          format = "{size-used} / {size-total} ({size-percentage})";
          folders = "/mnt/Data2";
        }
        {
          type = "disk";
          key = "Disk 4";
          format = "{size-used} / {size-total} ({size-percentage})";
          folders = "/run/media/ali-a/FE7673C376737B6B";
        }
        "battery"
        "poweradapter"
        "localip"
        "break"
        "colors"
      ];
    };
  };
}
