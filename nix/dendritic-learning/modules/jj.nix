# Dendritic jj.
#
# Installs jj and jjui.

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.jj = { pkgs, ... }: { # and this is the darwin module
    environment.systemPackages = [
      pkgs.jjui
      pkgs.jujutsu
    ];
  };
}
