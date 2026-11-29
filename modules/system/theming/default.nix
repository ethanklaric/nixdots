{moduleWithSystem, ...}: {
  flake.nixosModules.theming = moduleWithSystem ({pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      adw-gtk3
      nwg-look
      papirus-icon-theme
      whitesur-cursors
    ];

    fonts = {
      packages = with pkgs; [
        # serif
        inter

        # monospace
        jetbrains-mono
      ];

      fontconfig = {
        enable = true;
        defaultFonts = {
          serif = ["Inter"];
          monospace = ["Jetbrains Mono"];
        };
      };
    };

    environment.variables = {
      XCURSOR_THEME = "WhiteSur Cursors";
      XCURSOR_SIZE = "24";
    };

    programs = {
      dconf = {
        enable = true;
        profiles.user.databases = [
          {
            lockAll = false;
            settings = {
              "org/gnome/desktop/interface" = {
                gtk-theme = "adw-gtk3";
                icon-theme = "Papirus";
              };
            };
          }
        ];
      };
    };
  });
}
