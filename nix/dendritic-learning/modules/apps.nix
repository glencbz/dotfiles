# Apps

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.apps = { pkgs, ... }: { # and this is the darwin module
    homebrew.casks = [
      "blender"
    ];
  };
}

