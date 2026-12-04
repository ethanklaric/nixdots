{moduleWithSystem, ...}: {
  flake.nixosModules.theming = moduleWithSystem ({
    pkgs,
    unfreePkgs,
    ...
  }: {
    environment.systemPackages =
      (with pkgs; [
        adw-gtk3
        nwg-look
        papirus-icon-theme
      ])
      ++ (with unfreePkgs; [
        apple-cursor
      ]);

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
          serif = ["Inter Regular"];
          monospace = ["Jetbrains Mono"];
        };
      };
    };

    environment.variables = {
      XCURSOR_THEME = "macOS";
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
