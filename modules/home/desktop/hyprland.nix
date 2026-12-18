{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    settings = {
        config = {
            general = {
                gaps_in = 5;
                gaps_out = 20;
                border_size = 2;

                resize_on_border = false;
                allow_tearing = false;

                layout = "scrolling";
              };
            decoration = {
                rounding = 0;
                rounding_power = 1;

                active_opcity = 0.75;
                inactove_opcity = 0.75;

                shadow = {
                    enable = true;
                    range = 4;
                    render_power = 3;
                  };

                blur = {
                    enable = true;
                    size = 3;
                    passes = 1;
                  };
              };
          };
      };
  };
}
