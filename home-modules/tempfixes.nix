{...}:
{
  programs.mpv = {
    enable = true;
    # pipewire silent 2026-12-15
    config.audio-device = "alsa";
  };


  xdg = {
    enable = true;
    desktopEntries = {
      hakuneko = {
        name = "Hakuneko [temp fix]";
        type = "Application";
        exec = "hakuneko --no-sandbox"; # fix crash on launch 07 Dec 2025
      };
    };
  };
}
