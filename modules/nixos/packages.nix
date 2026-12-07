{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    curl
    jq
    iw
    rsync
    rclone
    unzip
    unrar
    pavucontrol
    wlr-randr
    wl-clipboard
    cliphist
    dex
    resvg
    xdg-user-dirs
    sbctl
  ];
}
