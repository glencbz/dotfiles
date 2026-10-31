
{ config, inputs, ... }: {
  flake.darwinConfigurations.hotboi = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      inputs.home-manager.darwinModules.home-manager
      {
        networking.hostName = "hotboi";
        nixpkgs.hostPlatform = "x86_64-darwin";
        system.stateVersion = 6;
        system.primaryUser = "glen";

        nix.settings.experimental-features = "nix-command flakes";

        homebrew.enable = true;

        # HM needs explicit config on darwin
        users.users.glen.home = "/Users/glen";
        home-manager = {
          useGlobalPkgs = true; # reuse system nixpkgs
          useUserPackages = true; # per-user packages
          backupFileExtension = "hm-bak"; # backs up existing dotfiles instead of failing

          users.glen = {
            home.stateVersion = "26.05";
            imports = with config.flake.modules.homeManager; [
              devtools
              languages
              shell
            ];
          };
        };
      }
      config.flake.modules.darwin.apps
      config.flake.modules.darwin.devtools
      config.flake.modules.darwin.fonts
      config.flake.modules.darwin.languages
      config.flake.modules.darwin.macDesktop
    ];
  };
}
