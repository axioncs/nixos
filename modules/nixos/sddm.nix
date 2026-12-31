{ pkgs, lib, config, ... }:
let
  hyprlandSession = pkgs.runCommand "hyprland-session-only" {
    passthru.providedSessions = [ "hyprland" ];
  } ''
    mkdir -p $out/share/wayland-sessions
    cp ${config.programs.hyprland.package}/share/wayland-sessions/hyprland.desktop \
       $out/share/wayland-sessions/
  '';
  umbrielSession = pkgs.runCommand "umbriel-session-only" {
    passthru.providedSessions = [ "umbriel" ];
  } ''
    mkdir -p $out/share/wayland-sessions
    cp ${config.programs.umbriel.package}/share/wayland-sessions/umbriel.desktop \
       $out/share/wayland-sessions/
  '';

  video = ../../assets/sddm/login.mp4;

  sddmTheme = (pkgs.sddm-astronaut.override {
    embeddedTheme = "hyprland_kath";
    themeConfig.Background = "Backgrounds/login.mp4";
  }).overrideAttrs (old: {
    installPhase = old.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds
      cp ${video} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/login.mp4
    '';
  });
in
{
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    wayland.enable = true;
    wayland.compositor = "kwin";
    theme = "sddm-astronaut-theme";
    extraPackages = [ sddmTheme pkgs.kdePackages.qtmultimedia ];
    settings.Theme = {
      CursorTheme = "Bibata-Modern-Ice";
      CursorSize = "20";
    };
  };

  services.displayManager.sessionPackages = lib.mkForce [ hyprlandSession umbrielSession ];

  environment.systemPackages = [ sddmTheme ];
  fonts.packages = [ sddmTheme ];

  environment.etc."sddm.conf.d/virtualkeyboard.conf".text = ''
    [General]
    InputMethod=
  '';
}
