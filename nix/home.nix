{ config, lib, pkgs, ... }:

let
  configDirs = [ "nvim" "helix" "git" "jj" "karabiner" "ghostty" "fish" ];
  # Snapshot only versioned configuration, never local identities or app state.
  dotfiles = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.intersection
      (lib.fileset.gitTracked ../.)
      (lib.fileset.unions (map (name: ../. + "/${name}") configDirs));
  };
in
{
  home.username = "xytis";
  home.homeDirectory = "/Users/xytis";
  home.stateVersion = "26.05";

  # Store-backed files inside real directories, leaving room for unmanaged
  # runtime state (e.g. fish_variables). Edit sources here, then rebuild.
  xdg.enable = true;
  xdg.configFile = lib.genAttrs configDirs (name: {
    source = "${dotfiles}/${name}";
    recursive = true;
  }) // {
    # Machine-local identity: manage the link, never copy its contents to the
    # world-readable Nix store or require it to be committed.
    "git/user".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.xrc/git/user";
  };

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
