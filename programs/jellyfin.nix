{pkgs, unstable, lib, ...}:
{
  environment.systemPackages = (with pkgs; [
    # server
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
    # client
    jellyfin-desktop
    # archived upstream -- #TODO look into alternative
    #jellyfin-rpc # discord rich presence
  ])
  ++ (with unstable; [
    jellyfin-mpv-shim
  ]);
  
  services.jellyfin = {
    enable = true;
    openFirewall = true;
    user = "user";
    #package = pkgs.jellyfin; # more up to date 2026-05-30
  };
  
  # RPC doesn't install service
  # adapted from official github
  #systemd.user.services.jellyfin-rpc = {
  #  enable = true;
  #  after = [ "network.target" ];
  #  wantedBy = [ "default.target" ];
  #  description = "jellyfin-RPC Service";
  #  serviceConfig = {
  #    Type = "simple";
  #    ExecStart= ''${pkgs.jellyfin-rpc}/bin/jellyfin-rpc'';
  #    #Restart="on-failure";
  #  };
  #};
}
