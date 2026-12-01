{ config, pkgs, lib, inputs, ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "xytis" ];
    substituters = [
      "https://cache.nixos.org"
      "https://cache.manic.systems"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
    ];
  };

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  # System-wide CLI packages
  environment.systemPackages = with pkgs; [
    zsh
    fish
    tack
  ];

  programs = {
    fish.enable = true;
    zsh.enable = true;
  };

  #system.defaults = {
  #  dock = {
  #    autohide = true;
  #    show-recents = false;
  #    mru-spaces = false;
  #  };
  #  finder = {
  #    AppleShowAllExtensions = true;
  #    FXPreferredViewStyle = "clmv"; # Column view
  #    ShowPathbar = true;
  #  };
  #  NSGlobalDomain = {
  #    AppleShowAllExtensions = true;
  #    InitialKeyRepeat = 15;
  #    KeyRepeat = 2;
  #  };
  #};

  # Enable Touch ID for sudo
  #security.pam.services.sudo_local.touchIdAuth = true;

  # Primary macOS User
  users.users.xytis = {
    name = "xytis";
    home = "/Users/xytis";
    shell = pkgs.fish;
  };

  # Wire up Home Manager inside nix-darwin
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.xytis = import ./home.nix;
  };

  # Used for backwards compatibility; check nix-darwin release notes before changing
  system.stateVersion = 6;
}
