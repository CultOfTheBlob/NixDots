{ pkgs, ... }: {
  xdg = {
    mimeApps = {
      enable = true;

      defaultApplications = {
        "inode/directory" = [ "yazi.desktop" ];

        "text/html" = [ "zen.desktop" ];
        "x-scheme-handler/http" = [ "zen.desktop" ];
        "x-scheme-handler/https" = [ "zen.desktop" ];
        "x-scheme-handler/about" = [ "zen.desktop" ];
        "x-scheme-handler/unknown" = [ "zen.desktop" ];

        "text/plain" = [ "zed.desktop" ];
        "text/markdown" = [ "zed.desktop" ];
        "application/json" = [ "zed.desktop" ];

        "application/pdf" = [ "org.kde.okular.desktop" ];

        "image/png" = [ "org.xfce.ristretto.desktop" ];
        "image/jpeg" = [ "org.xfce.ristretto.desktop" ];
        "image/webp" = [ "org.xfce.ristretto.desktop" ];
        "image/gif" = [ "org.xfce.ristretto.desktop" ];
        "image/svg+xml" = [ "org.xfce.ristretto.desktop" ];

        "video/mp4" = [ "mpv.desktop" ];
        "video/x-matroska" = [ "mpv.desktop" ];
        "audio/mpeg" = [ "mpv.desktop" ];
      };
    };

    portal = {
      enable = true;

      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-gnome
        pkgs.xdg-desktop-portal-termfilechooser
      ];

      config = {
        common.default = [
          "gnome"
          "gtk"
        ];

        niri = {
          default = [
            "gnome"
            "gtk"
          ];

          "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
        };
      };
    };

    configFile."xdg-desktop-portal-termfilechooser/config" = {
      force = true;
      text = ''
        [filechooser]
        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
        env=TERMCMD=kitty --class=file_chooser
        default_dir=$HOME
        open_mode=suggested
        save_mode=last
      '';
    };
  };
}
