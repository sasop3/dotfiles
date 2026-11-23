{libs,pkgs, ...}:

{
  config.opts = {
    updatetime = 100; # Faster completion

    number = true;
    splitbelow = false;
    splitright = true;

    autoindent = true;
    clipboard = "unnamedplus";
    expandtab = true;
    shiftwidth = 2;
    smartindent = true;
    tabstop = 2;

  };
}
