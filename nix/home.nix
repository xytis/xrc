{ config, pkgs, ... }:

{
  home.username = "xytis";
  home.homeDirectory = "/Users/xytis";
  home.stateVersion = "26.05"; 

  # User CLI tools
  home.packages = with pkgs; [
    ghostty-bin
    neovim
    helix
    devenv
    direnv
    mise
    fish
    zoxide
    eza
    bat
    fzf
    _1password-cli
    ripgrep
    git
    jujutsu
    darwin.trash
    cachix
    tailscale

    nerd-fonts.fira-code
    nerd-fonts.fira-mono

    (pkgs.writeShellScriptBin "xrc-switch" ''
      exec /usr/bin/sudo /run/current-system/sw/bin/darwin-rebuild \
        switch --no-flake -I darwin="$HOME/.xrc/nix" "$@"
    '')

    (pkgs.writeShellScriptBin "xrc-rollback" ''
      exec /usr/bin/sudo /run/current-system/sw/bin/darwin-rebuild \
        --rollback "$@"
    '')

    (pkgs.writeShellScriptBin "xrc-gc" ''
      # Collect unreferenced store paths without deleting profile generations.
      exec /usr/bin/sudo /run/current-system/sw/bin/nix-store --gc "$@"
    '')
  ];

  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}
