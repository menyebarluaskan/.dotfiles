if status is-interactive
    # Commands to run in interactive sessions can go here
end

set os_name (uname)

switch $os_name
    case Linux
        # adding DOTENET_ROOT
        export DOTNET_ROOT=/home/linuxbrew/.linuxbrew/opt/dotnet/libexec
        # set neovim as default editor
        export EDITOR=/home/linuxbrew/.linuxbrew/bin/nvim
        # alias vim=nvim
    case Darwin
        # adding DOTENET_ROOT
        export DOTNET_ROOT=/opt/homebrew/opt/dotnet/libexec
        # set neovim as default editor
        export EDITOR=/opt/homebrew/bin/nvim
end

alias vim=nvim
# starship init
if type -q starship
    starship init fish | source
end

# Hermes Agent command
fish_add_path "$HOME/.local/bin"

# vim keybindings enabled
function fish_user_key_bindings
    fish_vi_key_bindings
end
