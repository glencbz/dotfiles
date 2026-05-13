
{ config, inputs, ... }: {
  flake.darwinConfigurations.hotboi = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      {
        networking.hostName = "hotboi";
        nixpkgs.hostPlatform = "x86_64-darwin";
        system.stateVersion = 6;
        system.primaryUser = "glen";

        nix.settings.experimental-features = "nix-command flakes";

        homebrew.enable = true;
      }
      config.flake.modules.darwin.apps
      config.flake.modules.darwin.bun
      config.flake.modules.darwin.devtools
      config.flake.modules.darwin.fonts
      config.flake.modules.darwin.jj
      config.flake.modules.darwin.macDesktop
      config.flake.modules.darwin.rust
      config.flake.modules.darwin.shell
    ];
  };
}
