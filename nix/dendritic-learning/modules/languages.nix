# Dendritic programming language setup

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.homeManager.languages = { pkgs, ... }: { # this is the home manager module
    home.packages = [
      # Python
      pkgs.uv
      # Rust
      pkgs.rustc
      pkgs.cargo
      pkgs.rust-analyzer
      pkgs.rustfmt
      # Node
      pkgs.nodejs
    ];
  };

  flake.modules.darwin.languages = { pkgs, ... }: { # and this is the darwin module
    homebrew.brews = [
      "oven-sh/bun/bun"
    ];
  };
}
