{ ... }:
{
  programs.umbriel.enable = true;
  programs.xwayland.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
