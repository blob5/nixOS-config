{ ... }:

{
  # Set default applications for various MIME types
  xdg.mime.defaultApplications = {
    "inode/directory" = [ "org.gnome.Nautilus.desktop" ];

    # Common image MIME types
    "image/png" = [ "org.kde.gwenview.desktop" ];
    "image/jpeg" = [ "org.kde.gwenview.desktop" ];
    "image/jpg" = [ "org.kde.gwenview.desktop" ];
    "image/webp" = [ "org.kde.gwenview.desktop" ];
    "image/gif" = [ "org.kde.gwenview.desktop" ];
    "image/bmp" = [ "org.kde.gwenview.desktop" ];
    "image/tiff" = [ "org.kde.gwenview.desktop" ];

    # Text and code
    "text/plain" = [ "dev.zed.Zed.desktop" ];
    "text/x-python" = [ "dev.zed.Zed.desktop" ];
    "text/x-c" = [ "dev.zed.Zed.desktop" ];
    "text/x-c++src" = [ "dev.zed.Zed.desktop" ];
    "text/x-java" = [ "dev.zed.Zed.desktop" ];
    "text/x-shellscript" = [ "dev.zed.Zed.desktop" ];
    "text/x-ini" = [ "dev.zed.Zed.desktop" ];
    "text/x-toml" = [ "dev.zed.Zed.desktop" ];
    "application/json" = [ "dev.zed.Zed.desktop" ];
    "application/x-yaml" = [ "dev.zed.Zed.desktop" ];
    "application/xml" = [ "dev.zed.Zed.desktop" ];

    # PDF files → Zen Browser
    "application/pdf" = [ "zen-twilight.desktop" ];

    "x-scheme-handler/terminal" = [ "kitty.desktop" ];
    "x-scheme-handler/steam" = [ "steam.desktop" ];
  };
}
