{...}:
{
  programs.mpv = {
    enable = true;
    # pipewire silent 2026-12-15
    config.audio-device = "alsa";
  };
}
