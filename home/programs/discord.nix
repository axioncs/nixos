{ inputs, lib, ... }:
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
      phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      electron = {
        enable = true;
        clientMod = "equicord";
        branches = [ "ptb" ];
        openASAR.enable = false;
        krisp.enable = true;
      };
    };
    config.plugins = {
      alwaysAnimate.enable = true;
      anonymiseFileNames.enable = true;
      betterFolders.enable = true;
      betterGifPicker.enable = true;
      betterSettings.enable = true;
      clearUrls.enable = true;
      commandPalette.hotkey = [ ];
      copyEmojiMarkdown.enable = true;
      crashHandler.enable = true;
      customTimestamps.formats.enable = false;
      experiments.enable = true;
      fixSpotifyEmbeds.enable = true;
      messageLogger.enable = true;
      moreUserTags.tagSettings = {
        administrator.enable = false;
        chatModerator.enable = false;
        moderator.enable = false;
        moderatorStaff.enable = false;
        owner.enable = false;
        voiceModerator.enable = false;
        webhook.enable = false;
        enable = false;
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
      randomVoice.keybind = [ ];
      readAllNotificationsButton.enable = true;
      showHiddenChannels.enable = true;
      translate.enable = true;
      vcNarrator.voice = null;
    };
    extraConfig.plugins.questify.autoCompleteQuestCombinations = lib.concatMap (
      reward: map (task: "${reward}:${task}") questTaskTypes
    ) questRewardTypes;
    config.plugins.sunbird = {
      anonymise-file-names = {
        enable = true;
        randomisedLength = 7;
      };
      clear-urls.enable = true;
      message-logger.enable = true;
      permissions-viewer.enable = true;
      questify.enable = true;
      read-all.enable = true;
      taptap.enable = true;
      translate.enable = true;
    };
  };
}
