# Install

## macOS: nix-darwin and Home Manager

This workflow assumes Nix and nix-darwin are already installed. Keep this
checkout at `~/.xrc`, owned by your normal user:

```sh
git clone --recurse-submodules git@github.com:xytis/xrc.git ~/.xrc
```

`nix/home.nix` installs user packages and manages configuration files for
Fish, Neovim, Helix, Git, Jujutsu, Karabiner, and Ghostty. Git-tracked files
from these directories are snapshotted into the Nix store. Home Manager creates
real configuration directories containing individual links to immutable store
files, not links back to this checkout. Edit the sources and rebuild to deploy;
add new files to Git's index so they are included. Uncommitted edits to tracked
files are included. Retained generations preserve the deployed snapshots.

Untracked/local state is not copied into the store: this includes Fish universal
variables, Git's local `user` include, Jujutsu caches, and Karabiner backups.
The real directories can hold that unmanaged state alongside managed files.
Preserve any needed local state manually during the handoff. In particular,
copy `fish_variables` into its new configuration directory to retain its settings.

Git's `user` file is the deliberate exception to immutable configuration:
Home Manager links `~/.config/git/user` to the ignored `~/.xrc/git/user` file.
Keep or create that local file on each machine; its contents are neither copied
into the Nix store nor versioned with generations. Changes apply immediately,
without rebuilding. Do not add it or any secrets to Git. If an independent
`~/.config/git/user` already exists, preserve it before activation, which will
refuse to overwrite it.

Managed files are read-only. Make configuration changes in this checkout,
not through tools that rewrite them (such as Fisher, Karabiner's settings UI,
or Neovim's plugin lockfile updater). Such tools may fail to write or replace
a managed link; the next Home Manager activation can then report a collision.

Fish's system environment integration is enabled in `nix/darwin.nix`. Its
personal configuration is deployed from `fish/`; do not also enable Home
Manager's Fish config generation without resolving overlapping file declarations.

### One-time handoff from the legacy installer

Home Manager deliberately refuses to overwrite unmanaged configuration paths.
Before the first activation with these declarations, move the old links aside.
For each of `fish`, `nvim`, `helix`, `git`, `jj`, `karabiner`, and `ghostty`,
inspect the existing path and rename it to a backup, for example:

```sh
ls -ld ~/.config/fish
mv -i ~/.config/fish ~/.config/fish.pre-home-manager
```

Only rename paths that exist. Keep the backup destinations absent (do not move
onto an existing backup directory). Renaming a symlink preserves the checkout
it points to. Real configuration directories should also be preserved and
reviewed before choosing the checkout's configuration instead.

Then build and activate:

```sh
sudo darwin-rebuild switch --no-flake -I darwin="$HOME/.xrc/nix"
```

Subsequent updates can use `xrc-switch`; `xrc-rollback` activates the previous
system generation, and `xrc-gc` collects unreferenced store paths without
deleting profile generations. If activation fails during the handoff, the
backed-up links remain available to restore.

Use a fresh shell after switching. If it inherits the previous Darwin
environment, explicitly refresh it:

```sh
/usr/bin/env -u __NIX_DARWIN_SET_ENVIRONMENT_DONE \
  /run/current-system/sw/bin/fish -l
```

### Package coverage

Home Manager retains all still-required tools previously installed by `install`:

| Legacy Homebrew package | Home Manager package |
| --- | --- |
| fish | fish |
| neovim | neovim |
| helix | helix |
| zoxide | zoxide |
| eza | eza |
| bat | bat |
| fzf | fzf |
| trash | darwin.trash |
| mise | mise |
| ripgrep | ripgrep |
| jj | jujutsu |

`just`, `fd`, `difftastic`, and `hunk` are intentionally retired, not missing
dependencies. The old Hunk configuration link is not adopted or removed.
Existing Homebrew installations are not automatically uninstalled.

Repository updates and Tack pin updates remain explicit, user-owned operations;
activation does not fetch Git changes or run the legacy `update` script.

## Legacy installer

`install` is retained for reference. It requires Homebrew, runs `update`, and
creates unmanaged configuration links. Do not run it alongside the Home Manager
workflow.
