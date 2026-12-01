{...}: {
  flake.nixosModules.gdm = {
    services.displayManager = {
      gdm = {
        enable = true;
      };

      autoLogin = {
        enable = true;
        user = "ethan";
      };

      defaultSession = "mango";
    };
  };
}
