{...}: {
  flake.nixosModules.discord = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      (discord.override {
        pname = "discord-canary";
        withOpenASAR = true;
        withEquicord = true;
      })
    ];
  };
}
