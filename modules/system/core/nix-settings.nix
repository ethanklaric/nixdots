{inputs, ...}: {
  perSystem = {system, ...}: {
    _module.args = {
      unstablePkgs = import inputs.nixpkgs-unstable {
        inherit system;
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
  };
}
