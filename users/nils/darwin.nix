{ config, pkgs, username, ... }:

{
  # Needed for home-manager and general user management
  system.primaryUser = username;

  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
    shell = pkgs.zsh;
  };

  # Keep Homebrew around for GUI apps (casks); CLI packages come from nix.
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      # Don't let brew manage anything yet; we'll clean up manually first.
      cleanup = "none";
    };
    # Empty for now: GUI casks will be declared here later.
    casks = [ ];
    brews = [ ];
  };

  environment.variables.EDITOR = "nvim";

  security.pam.services.sudo_local.touchIdAuth = true;

  # GUI-level fonts must be declared here (not in home.packages) so macOS
  # font registration sees them.
  fonts.packages = [ pkgs.fira-code ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (pkgs.lib.getName pkg) [
      "1password-cli"
    ];

  # Determinate Systems manages the nix daemon itself; nix-darwin must stay out.
  nix.enable = false;

  system.stateVersion = 6;

  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToEscape = true;
}
