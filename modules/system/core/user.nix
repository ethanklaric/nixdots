{...}: {
  flake.nixosModules.user = {...}: {
    users.users.ethan = {
      isNormalUser = true;
      initialPassword = "123";
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
