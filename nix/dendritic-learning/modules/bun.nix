# Dendritic bun

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.bun = { pkgs, ... }: { # and this is the darwin module
    homebrew.brews = [
      "oven-sh/bun/bun"
    ];
  };
}
