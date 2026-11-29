{...}: {
  flake.nixosModules.greetd = {pkgs, ...}: {
    services.greetd = {
      enable = true;
      settings = {
        initial_session = {
          command = "mango";
          user = "ethan"; # auto-login on first start, no password required
        };
        default_session = {
          command = "${pkgs.greetd.tuigreet}/bin/tuigreet --cmd mango";
          user = "greeter";
        };
      };
    };
  };
}
