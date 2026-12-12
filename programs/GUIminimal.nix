{pkgs, unstable, ...}:{
  environment.systemPackages = (with pkgs; [
      # terminal emulators
      kitty 
      ghostty
      kdePackages.yakuake

      networkmanagerapplet  # wifi systray
      dunst libnotify       # desktop notifications
      wofi                  # menu/applauncher

      # file explorer
      kdePackages.dolphin
      #xfce.thunar

      ## image viewer
      libwebp libheif 
      kdePackages.gwenview 
      photoqt
      
      # music
      blanket # ambient sounds

      ## pdf
      kdePackages.okular
      # comics manga
      yacreader

      # math
      qalculate-gtk
       
      # font display
      font-manager
  ])
  ++ (with unstable; [
      tauon
  ]);
}
