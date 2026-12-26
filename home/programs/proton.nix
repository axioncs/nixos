{ pkgs, ... }:

let
  protonGE = pkgs.proton-ge-bin_edge;
in
{
  home.file.".local/share/Steam/compatibilitytools.d/proton-ge".source =
    protonGE.steamcompattool or protonGE;
}
