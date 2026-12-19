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

      # 2025-12-07
      # fix crash on launch
      # caused by old electron version, now insecure anyway
      hakuneko = {
        name = "Hakuneko [temp fix]";
        type = "Application";
        exec = "hakuneko --no-sandbox";
      };
      
      # 2026-12-04
      # youtube + librewolf timespoof = Something went wrong in ~60s
      # mpv looks like a bot, so use cookies and sleep
      mpv-yt = {
        name = "mpv youtube";
        type = "Application";
        exec = "mpv --force-window --idle "+
          "--ytdl-raw-options="+
            "sleep-requests=0.71,"+
            "sleep-interval=11,"+
            "max-sleep-interval=17,"+
            "retry-sleep=fragment:exp=1:23,"+
            "cookies=/home/user/Desktop/cookies.txt,"+
            "concurrent-fragments=1"
        ;
      };
    };
  };
}
