# Dendritic shell setup
#
# Installs the goodies I want on my shell

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.shell = { pkgs, ... }: { # and this is the darwin module
    environment.systemPackages = [
      # Preferred prompt
      pkgs.starship
      # Other shell utilities
      pkgs.fd
      pkgs.fzf
      pkgs.ripgrep
    ];

    homebrew.brews = [
      "autojump"
    ];
  };
}
