{inputs, ...}: {
  perSystem = {system, ...}: {
    _module.args = {
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit system;
      };

      unfreePkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    };
  };

  flake.nixosModules.nix-settings = {
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];

        extra-substituters = ["https://noctalia.cachix.org"];
        extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
      };

      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than +5";
      };
    };

    nixpkgs.config = {
      allowUnfree = true;
    };

    system.stateVersion = "26.05";
  };
}
