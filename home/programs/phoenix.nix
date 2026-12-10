{
  inputs,
  ...
}:
{
  imports = [ inputs.discord-phoenix.homeModules.phoenix ];

  programs.phoenix = {
    enable = true;

    plugins = {
      anonymise-file-names = {
        enable = true;
        settings.randomisedLength = 7;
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
