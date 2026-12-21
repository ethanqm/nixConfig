{pkgs,lib, ...}:
{
  #following https://chrastecky.dev/gaming/persistent-packages-on-steam-deck-using-nix
  home.username = lib.mkOverride 80 "deck";
  home.homeDirectory = lib.mkOverride 80 "/home/deck";

  targets.genericLinux.enable = true;


  programs.bash = {
    enable = true;
    initExtra = ''
      if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then . $HOME/.nix-profile/etc/profile.d/nix.sh; fi

      export NIX_SHELL_PRESERVE_PROMPT=1
      if [[ -n "$IN_NIX_SHELL" ]]; then
        export PS1="$PS1(nix-shell) "
      fi
    '';
  };

  home.stateVersion = "26.05"; # Please read the comment before changing.

  programs.home-manager.enable = true;

  nixpkgs.config.allowUnfree = true;
  home.packages = (with pkgs; [
    nix-tree
    megasync
    megacmd
    arx-libertatis
    ludusavi
    lf
  ]);
  services.megasync.enable = true;
}
