# Dendritic mac desktop goodies
#
# Mac desktop utilities

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.macDesktop = { pkgs, ... }: { # and this is the darwin module
    homebrew.casks = [
      "nikitabobko/tap/aerospace@0.12.0"
      "monitorcontrol"
    ];
  };
}
