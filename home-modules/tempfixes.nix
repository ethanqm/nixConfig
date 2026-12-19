{...}:
{
  programs.mpv = {
    enable = true;
    # pipewire silent 2026-12-15
    config.audio-device = "alsa";
  };


  xdg = {
    enable = true;
    # run programs with a mess of flags to fix issues
    # could use aliases, but better for GUIs
    desktopEntries = (builtins.mapAttrs 
      # just add application type to everything
      # define only name and exec
      (name: set: set // {type = "Application";}) 
      {
        # 2025-12-07
        # fix crash on launch
        # caused by old electron version, now insecure anyway
        # workaround since late 2023:
        # https://github.com/manga-download/hakuneko/issues/6455
        hakuneko = {
          name = "Hakuneko [temp fix]";
          exec = "hakuneko --no-sandbox";
        };
        
        # 2026-12-04
        # youtube + librewolf timespoof = Something went wrong in ~60s
        # https://bugzilla.mozilla.org/show_bug.cgi?id=2101361#c9
        # mpv looks like a bot, so use cookies and sleep
        mpv-yt = {
          name = "mpv youtube";
          exec = "mpv --force-window --idle "
            +"--ytdl-raw-options="
              +"sleep-requests=0.71"
              +",sleep-interval=11"
              +",max-sleep-interval=17"
              +",retry-sleep=fragment:exp=1:23"
              +",cookies=/home/user/Desktop/cookies.txt" # from browser addon
              +",concurrent-fragments=1"
          ;
        };

      }
    );
  };
}
