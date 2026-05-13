
{ config, inputs, ... }: {
  flake.darwinConfigurations.hotboi = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      config.flake.modules.darwin.jj
      {
        networking.hostName = "hotboi";
        nixpkgs.hostPlatform = "x86_64-darwin";
        system.stateVersion = 6;
      }
    ];
  };
}
