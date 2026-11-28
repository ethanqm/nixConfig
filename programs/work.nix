{pkgs,unstable, ...}: {
  environment.systemPackages = (with pkgs; [
    zoom-us
    google-chrome
    libreoffice
    microsoft-edge
  ])
  #++(with unstable; [
  #])
  ;
}
