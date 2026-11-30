{ ... }:

{
  home.sessionVariables = {
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

  home.file.".config/noctalia/bin/noctalia-lens" = {
    source = ./bin/noctalia-lens;
    executable = true;
  };
}
