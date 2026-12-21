{ config, pkgs, username, ... }:

{
  # Needed for home-manager and general user management
  system.primaryUser = username;

  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
    shell = pkgs.zsh;
  };

  # Homebrew is kept for packages that should track upstream releases
  # (self-updating casks) or have no nixpkgs packaging (asimov).
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      # Remove brew-installed packages no longer declared here (e.g. the
      # old bluesnooze cask after it moved to nixpkgs below).
      cleanup = "uninstall";
    };
    # GUI apps that should always be up-to-date.
    casks = [ "sbx" "opencode-desktop" ];
    # asimov has no nixpkgs packaging but is an important part of backups.
    brews = [ "asimov" ];
  };

  # GUI-level apps from nixpkgs. Bluesnooze moves from brew to nixpkgs.
  environment.systemPackages = [ pkgs.bluesnooze ];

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
