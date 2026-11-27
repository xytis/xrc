let
  inputs = import ./.tack;

  system = "aarch64-darwin";
in
inputs.nix-darwin.lib.darwinSystem {
  inherit system;
  specialArgs = { inherit inputs; };
  modules = [
    inputs.home-manager.darwinModules.home-manager
    ./darwin.nix
  ];
}
