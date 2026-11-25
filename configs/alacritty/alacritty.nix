{

programs.alacritty = {
	enable = true;
	settings = {
		  window = {
		    dimensions = {
		    columns = 104;
		    lines = 27;
		  };
	  };

    keyboard.bindings = [
      {
        key = "T";
        mods = "Control";
        action = "CreateNewWindow";
      }

      {
        key = "W";
        mods = "Control";
        action = "Quit";
      }

    ];
  };
};

}

