let
  fileManager = "kitty -e fish -ic yazi";

  workspaceBinds = builtins.listToAttrs (builtins.genList (i: {
    name = "Mod+${toString (i + 1)}";
    value = "workspace-switch ${toString (i + 1)}";
  }) 9);

  moveWorkspaceBinds = builtins.listToAttrs (builtins.genList (i: {
    name = "Mod+Alt+${toString (i + 1)}";
    value = "window-move-to-workspace ${toString (i + 1)}";
  }) 9);
in
{
  programs.umbriel.settings.keybinds = {
    "Mod" = "spawn noctalia msg panel-toggle launcher";

    "Mod+Return" = "spawn kitty";
    "Mod+T" = "spawn kitty";
    "Mod+E" = "spawn ${fileManager}";
    "Mod+Shift+E" = "spawn nautilus";
    "Mod+W" = "spawn zen-twilight";
    "Mod+C" = "spawn zeditor";
    "Mod+H" = "spawn stremio-enhanced";
    "Mod+Alt+G" = "spawn faugus-launcher";
    "Mod+Alt+S" = "spawn feishin";
    "Mod+B" = "spawn aula-s75pro";

    "Ctrl+Mod+A" = "spawn noctalia msg screenshot-region --freeze-screen --no-save-to-file --copy-to-clipboard --pipe-to-command --pipe-command '~/.config/noctalia/bin/noctalia-lens'";
    "Ctrl+Mod+Z" = "spawn noctalia msg screenshot-region --freeze-screen --no-save-to-file --no-copy-to-clipboard --pipe-to-command --pipe-command 'tesseract stdin stdout -l eng 2>/dev/null | wl-copy'";

    "Alt+Space" = "spawn noctalia msg panel-toggle launcher";
    "Mod+I" = "spawn noctalia msg settings-toggle";
    "Mod+Shift+X" = "spawn noctalia msg session lock";
    "Mod+Alt+X" = "spawn noctalia msg panel-toggle session";
    "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
    "Mod+R" = "spawn noctalia msg config-reload";
    "Mod+Space" = "spawn noctalia msg panel-toggle control-center";
    "Mod+Shift+A" = "spawn noctalia msg panel-toggle control-center system";
    "Mod+Shift+W" = "spawn noctalia msg panel-toggle noctalia/wallhaven:browser";
    "Mod+N" = "spawn noctalia msg panel-toggle control-center notifications";
    "Mod+Alt+V" = "spawn noctalia msg panel-toggle control-center audio";

    "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
    "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
    "Mod+F2" = "spawn noctalia msg brightness-up";
    "Mod+F1" = "spawn noctalia msg brightness-down";

    "Mod+Ctrl+Space" = "spawn noctalia msg media toggle";
    "XF86AudioPlay" = "spawn noctalia msg media toggle";
    "XF86AudioPause" = "spawn noctalia msg media toggle";
    "Mod+Ctrl+Equal" = "spawn noctalia msg media next";
    "XF86AudioNext" = "spawn noctalia msg media next";
    "Mod+Ctrl+Minus" = "spawn noctalia msg media previous";
    "XF86AudioPrev" = "spawn noctalia msg media previous";
    "XF86AudioStop" = "spawn noctalia msg media stop";

    "XF86AudioMicMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
    "XF86AudioMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
    "Mod+Shift+M" = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
    "XF86AudioRaiseVolume" =
      "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+";
    "XF86AudioLowerVolume" =
      "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-";

    "Mod+Q" = "window-close";
    "Mod+Alt+Q" = "window-close";
    "Mod+Left" = "window-focus-left";
    "Mod+Right" = "window-focus-right";
    "Mod+Up" = "window-focus-up";
    "Mod+Down" = "window-focus-down";
    "Mod+Shift+Left" = "window-move-left";
    "Mod+Shift+Right" = "window-move-right";
    "Mod+Shift+Up" = "window-move-up";
    "Mod+Shift+Down" = "window-move-down";
    "Mod+Alt+Space" = "window-toggle-floating";
    "Mod+F" = "window-toggle-fullscreen";
    "Mod+Alt+F" = "window-toggle-maximize";
    "Mod+Alt+D" = "scratchpad-toggle";

    "Print" = "spawn noctalia msg screenshot-fullscreen";
    "Ctrl+Print" = "spawn noctalia msg screenshot-region";
    "Mod+Shift+Escape" = "session-quit";
    "Mod+Shift+P" = "spawn umbriel msg dpms-off";
    "Mod+Tab" = "spawn snappy-switcher next --mod super";
    "Alt+Tab" = "spawn snappy-switcher next --workspace --mod alt";
  } // workspaceBinds // moveWorkspaceBinds;
}
