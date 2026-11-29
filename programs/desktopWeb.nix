{pkgs, unstable, ...}:{
  environment.systemPackages = (with pkgs; [
      # web
      #firefox # AI website creator ad in settings menu 🚮
      mullvad-vpn
      mullvad-browser
      qbittorrent
      brave
      megasync
      droidcam

      vscode
      librewolf
  ])
  ++ (with unstable; [
      discord
  ])
  ;
  
}
