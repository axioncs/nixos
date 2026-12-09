{ ... }:

{
  programs.zen-browser.profiles.default = {
    spacesForce = true;
    pinsForce = true;

    spaces = {
      "Chaos" = {
        position = 1000;
      };

      "Study" = {
        position = 2000;
      };

      "Socials" = {
        position = 3000;
      };
    };

    pins = {
      "Claude" = {
        url = "https://claude.ai/";
        position = 101;
        isEssential = true;
      };
      "ChatGPT" = {
        url = "https://chatgpt.com/";
        position = 102;
        isEssential = true;
      };
      "GitHub" = {
        url = "https://github.com/";
        position = 103;
        isEssential = true;
      };
      "Gmail" = {
        url = "https://mail.google.com/";
        position = 104;
        isEssential = true;
      };
      "Google Keep" = {
        url = "https://keep.google.com/";
        position = 105;
        isEssential = true;
      };
      "Sofascore" = {
        url = "https://www.sofascore.com/";
        position = 106;
        isEssential = true;
      };
    };
  };
}
