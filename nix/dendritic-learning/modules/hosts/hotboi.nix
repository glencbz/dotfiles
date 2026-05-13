
{ config, inputs, ... }: {
  flake.darwinConfigurations.hotboi = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      {
        networking.hostName = "hotboi";
        nixpkgs.hostPlatform = "x86_64-darwin";
        system.stateVersion = 6;
      }
      config.flake.modules.darwin.devtools
      config.flake.modules.darwin.jj
      config.flake.modules.darwin.rust
      config.flake.modules.darwin.shell
    ];
  };
}
