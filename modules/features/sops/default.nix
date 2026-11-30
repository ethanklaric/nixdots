{inputs, ...}: {
  flake.nixosModules.sops = {...}: {
    imports = [inputs.sops-nix.nixosModules.default];

    sops = {
      #age.keyFile = "/home/ethan/secrets/keys.txt";
      age.sshKeyPaths = [
        "/etc/ssh/ssh_host_ed25519_key"
      ];
      defaultSopsFile = ./secrets.yaml;

      secrets = {
        "git/private-key" = {
          owner = "ethan";
          mode = "0400";
        };
      };
    };
  };
}
