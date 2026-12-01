# Bootstrap macOS

## 1. Ensure dependencies

```sh
xcode-select --install
sh <(curl -L https://nixos.org/nix/install) --daemon
```

## 2. Clone

```sh
git clone https://github.com/xytis/xrc.git ~/.xrc
touch ~/.xrc/git/user
```

`git/user` stays local and ignored by Git.

## 3. Build and activate

```sh
nix-build --extra-experimental-features 'nix-command flakes' ./nix -A system -o result
sudo "$(command -v nix-env)" -p /nix/var/nix/profiles/system --set ./result
sudo ./result/sw/bin/darwin-rebuild activate
```

## 4. Colour the fish

```
tide configure
```

## Later

```sh
xrc-switch    # Rebuild and activate
xrc-rollback  # Activate the previous generation
xrc-gc        # Collect unused store paths; retain generations
```
