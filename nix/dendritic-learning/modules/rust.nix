# Dendritic rust setup

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.rust = { pkgs, ... }: { # and this is the darwin module
    environment.systemPackages = [
      # Preferred prompt
      pkgs.rustc
      pkgs.cargo
      pkgs.rust-analyzer
      pkgs.rustfmt
    ];
  };
}
