# Dendritic dev tools setup
#
# Installs the misc developer tools I use that aren't obviously shell.

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.darwin.devtools = { pkgs, ... }: { # and this is the darwin module
    environment.systemPackages = [
      pkgs.iterm2
      pkgs.just
      pkgs.neovim
      pkgs.tmux
      pkgs.vim
      # jj
      pkgs.jjui
      pkgs.jujutsu
    ];

    homebrew.brews = [
      "tmuxp"
    ];
  };
}
