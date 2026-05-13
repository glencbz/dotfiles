# Dendritic fonts.
#
# Installs fonts. Break this up if I need more font granularity.

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.fonts = { pkgs, ... }: { # and this is the darwin module
      fonts.packages = 
      [
        # Main coding font
        pkgs.nerd-fonts.jetbrains-mono
        # Backup? idk
        pkgs.nerd-fonts.fira-code
      ];
  };
}
