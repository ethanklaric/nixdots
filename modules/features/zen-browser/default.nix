{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zen-browser = moduleWithSystem ({self', ...}: {
    environment.systemPackages = [
      self'.packages.zen-browser
    ];
  });

  perSystem = {pkgs, ...}: let
    system = pkgs.stdenv.hostPlatform.system;
  in {
    packages.zen-browser = inputs.zen-browser.packages.${system}.default.override {
      extraPrefs = ''
        // welcome screen
        user_pref("zen.welcome-screen.seen", true);
        user_pref("browser.aboutwelcome.enabled", false);

        // tabs on right
        user_pref("zen.tabs.vertical.right-side", true);

        // privacy
        user_pref("privacy.donottrackheader.enabled", true);
        user_pref("browser.send_pings", false);

        // browser behavior
        user_pref("browser.tabs.loadInBackground", true);
        user_pref("browser.toolbars.bookmarks.visibility", "never");

        // disable annoying prompts
        user_pref("browser.aboutConfig.showWarning", false);
      '';

      extraPolicies = {
        DisableAppUpdate = true;
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        DontCheckDefaultBrowser = true;

        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
      };
    };
  };
}
