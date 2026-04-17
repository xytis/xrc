# Plug brew
/opt/homebrew/bin/brew shellenv | source

# Plug mise
# mise activate fish | source

fish_add_path ~/.bin

if status is-interactive
    zoxide init fish | source
    abbr --add xrc vim ~/.xrc

    set -gx EDITOR nvim

    set -gx HOMEBREW_REQUIRE_TAP_TRUST 1

    function fish_greeting
    end
end

# vim: set expandtab filetype=fish ts=4 sw=4:
