# Dendritic shell setup
#
# Installs the goodies I want on my shell

{ ... }: { # Claude says this outer level is the flake-parts module
  flake.modules.homeManager.shell = { pkgs, ... }: { # this is the home manager module
    home.packages = [
      # Other shell utilities
      pkgs.fd
      pkgs.ripgrep
    ];

    programs.zsh = {
      enable = true;

      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell"; # Disabled by starship

        plugins = ["jj"];
      };

      sessionVariables.EDITOR = "nvim";
      # TODO move out the dotfiles dir to a config
      shellAliases.nixreload = "sudo darwin-rebuild switch --flake ~/code/dotfiles/nix";
    };

    # Installs and does the zsh init
    programs.starship.enable = true;
    programs.fzf.enable = true;
    programs.autojump.enable = true;
  };
}
