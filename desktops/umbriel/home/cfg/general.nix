{
  programs.umbriel.settings = {
    general = {
      xwayland = true;
      autostart = [
        "systemctl --user start umbriel-session.target"
        "systemd-run --user --scope --slice=app.slice --unit=noctalia -- noctalia"
        "snappy-switcher --daemon"
        "udiskie --no-tray --automount --notify"
      ];
    };

    events = {
      lid_close = "umbriel msg output-disable eDP-1";
      lid_open = "umbriel msg output-enable eDP-1";
    };

    output.eDP-1 = {
      mode = "2880x1800@120";
      position = [ 0 0 ];
      scale = 1.5;
    };

    layout.gap = 5;

    appearance = {
      prefer_no_csd = true;
      border_width = 0;
      outer_border_width = 0;
      corner_radius = 15;
      opaque_fullscreen = true;
    };

    input = {
      keyboard = {
        layout = "us";
        repeat_delay = 250;
        repeat_rate = 35;
        numlock_toggle = false;
      };
      touchpad.natural_scroll = true;
    };
  };
}
