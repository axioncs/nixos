{ inputs, lib, pkgs, ... }:
let
  questRewardTypes = [ "4" "2" "3" "1" ];
  questTaskTypes = [
    "WATCH_VIDEO"
    "WATCH_VIDEO_ON_MOBILE"
    "ACHIEVEMENT_IN_ACTIVITY"
    "PLAY_ACTIVITY"
    "PLAY_ON_DESKTOP"
    "PLAY_ON_PLAYSTATION"
    "PLAY_ON_XBOX"
  ];
in
{
  imports = [ inputs.nixcord.homeModules.nixcord ];
  programs.nixcord = {
    enable = true;
    discord = {
      branches = [ "ptb" ];
      openASAR.enable = false;
      equicord.enable = true;
      krisp.enable = true;
    };
    config.plugins = {
      alwaysAnimate.enable = true;
      anonymiseFileNames.enable = true;
      betterFolders.enable = true;
      betterGifPicker.enable = true;
      betterSettings.enable = true;
      clearUrls.enable = true;
      commandPalette = {
        hotkey = [ ];
      };
      copyEmojiMarkdown.enable = true;
      crashHandler.enable = true;
      customTimestamps = {
        formats = {
          enable = false;
        };
      };
      experiments.enable = true;
      fixSpotifyEmbeds.enable = true;
      messageLogger.enable = true;
      moreUserTags = {
        tagSettings = {
          administrator = {
            enable = false;
          };
          chatModerator = {
            enable = false;
          };
          moderator = {
            enable = false;
          };
          moderatorStaff = {
            enable = false;
          };
          owner = {
            enable = false;
          };
          voiceModerator = {
            enable = false;
          };
          webhook = {
            enable = false;
          };
          enable = false;
        };
      };
      noTrack = {
        enable = true;
        disableAnalytics = false;
        disableStackDumping = false;
      };
      permissionsViewer.enable = true;
      questify = {
        enable = true;
        acknowledgedNotices = {
          quest-ban-warning-2026-08-07 = true;
          quest-ban-warning-2026-08-26 = true;
        };
        allowChangingDangerousSettings = true;
        questButtonBadgeCount = 9;
      };
      quickReply.enable = true;
      randomVoice = {
        keybind = [ ];
      };
      readAllNotificationsButton.enable = true;
      showHiddenChannels.enable = true;
      translate.enable = true;
      vcNarrator = {
        voice = null;
      };
    };
    extraConfig.plugins = {
      musicRichPresence = {
        showLastFmLogo = true;
      };
      questify = {
        autoCompleteQuestCombinations = lib.concatMap (
          reward: map (task: "${reward}:${task}") questTaskTypes
        ) questRewardTypes;
      };
    };
  };
}
