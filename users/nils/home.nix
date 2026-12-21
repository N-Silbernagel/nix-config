{ config, pkgs, username, ... }:

{
  home.username = "${username}";
  home.homeDirectory = "/Users/${username}";

  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false; # pinned nixpkgs 26.05 + hm release-25.11 is intentional for now

  home.packages = with pkgs; [
    # Core CLI tools (migrated from brew)
    git
    gitflow
    jq
    ripgrep
    fd
    fzf
    ncdu
    btop

    # Shells & prompt
    starship
    zsh
    zsh-autosuggestions
    zsh-syntax-highlighting

    # Secrets & backup
    restic
    sops

    # Tunnels & cloud
    gh
    google-cloud-sdk

    # Language toolchains
    nodejs_24
    python313
    uv
    gopls
    zig
    zls
    deno

    # Editors & media
    neovim

    # Misc
    _1password-cli
    fira-code
    wakeonlan
  ];

  programs.git = {
    enable = true;
    # .gitconfig is managed via dotfiles below; only ensure git exists on PATH
    settings = {
      init.defaultBranch = "main";
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.starship = {
    enable = true;
    settings = { }; # uses ~/.config/starship.toml symlinked below
  };

  # Dotfiles, symlinked from this repo
  home.file = {
    ".zshrc".source = ./dotfiles/zshrc;
    ".zshenv".source = ./dotfiles/zshenv;
    ".gitconfig".source = ./dotfiles/gitconfig;
    ".config/starship.toml".source = ./dotfiles/starship.toml;
    ".config/nvim".source = ./dotfiles/nvim;
  };

  # Let home-manager manage itself
  programs.home-manager.enable = true;
}
