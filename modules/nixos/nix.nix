{ config, pkgs, inputs, ... }:

{
  imports = [ inputs.nix-index-database.nixosModules.nix-index ];

  programs.nix-index-database.comma.enable = true;

  systemd.services.nix-daemon.path = [ pkgs.git ];

  nix.settings = {
      extra-substituters = [
        "https://cache.numtide.com"
      ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      ];
      trusted-users = [ "root" ];
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
      netrc-file = config.age.secrets.nix-netrc.path;
  };

    programs.nh = {
      enable = true;
      flake = "/home/${config.axioncs.username}/nixos";
      clean = {
        enable = true;
        dates = "daily";
        extraArgs = "--keep-since 5d";
      };
    };

    nix.extraOptions = ''
      !include ${config.age.secrets.nix-github-token.path}
    '';

  nixpkgs.config.allowUnfree = true;
  nix.settings.warn-dirty = false;
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    libX11
    libXi
    libxkbcommon
  ];
  zramSwap = {
    enable = true;
    memoryPercent = 100;
    priority = 100;
  };
}
