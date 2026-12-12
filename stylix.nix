{ pkgs, config, lib, ... }:
{
  stylix = {
    enable = true;
    # KDE support limited, ignoring
    #targets.qt.enable = false;
    #targets.regreet.enable = false;
    # wallpaper
    image = ./home-modules/wallpapers/creatiflux-overpaint-final.webp;
    # Check: https://tinted-theming.github.io/tinted-gallery/
    #        https://github.com/tinted-theming/schemes/tree/spec-0.11/base16
    # I like:
    # selenized-[light|dark]
    # atelier seaside (dark)
    base16Scheme = "${pkgs.base16-schemes}/share/themes/atelier-seaside.yaml";
    polarity = "dark";
    opacity = {
      applications = 0.9;
      terminal = 0.9;
      desktop = 0.9;
      popups = 0.9;
    };

    fonts = {
      sizes = {
        applications = 10;
        terminal = 12;
        desktop = 10;
        popups = 10;
      };
      # fc-list | grep for names
      #monospace = {
      #  package = pkgs.nerd-fonts.bigblue-terminal;
      #  name = "BigBlueTermPlus Nerd Font";
      #};
      monospace = {
        package = pkgs.nerd-fonts.inconsolata;
        name = "Inconsolata";
      };
    };

  };
}
