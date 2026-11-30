{
  programs.umbriel.settings.window_rule = [
    {
      match.is_focused = true;
      opacity = 0.85;
    }
    {
      match.is_focused = false;
      opacity = 0.80;
    }
    {
      match.app_id = [
        "^mpv$"
        "^stremio-enhanced$"
        "^hayase$"
        "^steam_proton$"
        "^steam_app_.*"
        "^gamescope$"
        "^Waydroid$"
      ];
      opacity = 1.0;
    }
    {
      match.app_id = "^dev.noctalia.Noctalia$";
      default_floating = true;
      default_size = [ 1020 900 ];
    }
    {
      match.title = "^(Pick game to add|Open File|Location|Open Files|Open Folder|Open|Save|Save As|Export|Import|Choose File|Rename|Select what to share)$|File Upload";
      default_floating = true;
      default_size = [ 1000 600 ];
    }
    {
      match.app_id = "^(DesktopEditors|imv)$";
      default_floating = true;
    }
    {
      match.title = "^(Picture-in-Picture|Picture in picture)$";
      default_floating = true;
      default_size = [ 320 200 ];
    }
  ];
}
