set fish_greeting # disable fish greeting

# env variables
set -U LANG en_US.UTF-8
set -U LC_ALL en_US.UTF-8

# set -U GOPATH (go env GOPATH)
# set -Ux PYENV_ROOT $HOME/.pyenv
set -Ux PNPM_HOME $HOME/.local/share/pnpm
set -Ux NODE_PATH $HOME/.nvm/versions/node/v18.18.0/bin/node
#set -Ux NODE_OPTIONS --openssl-legacy-provider
set -U EDITOR nvim
set -x DOCKER_HOST "unix://$HOME/.colima/default/docker.sock"

# added stuff to PATH

# importing machine-name based config (RZP1514 / arch)
# set host_config ~/.config/fish/config.(hostname).fish
# test -r $host_config; and source $host_config

switch (uname)
  case Linux
    # commands for Linux go here
  case Darwin
    # commands for OS X go her
    
    fish_add_path /opt/homebrew/bin
    fish_add_path /opt/homebrew/sbin
    
    # use curl from homebrew
    set -gx LDFLAGS "-L/opt/homebrew/opt/curl/lib"
    set -gx CPPFLAGS "-I/opt/homebrew/opt/curl/include"

    fish_add_path /opt/homebrew/opt/curl/bin
  case FreeBSD NetBSD DragonFly
    echo Hi Beastie!
  case '*'
    echo Hi, stranger!
end

fish_add_path $PNPM_HOME
# fish_add_path $GOPATH/bin
fish_add_path $HOME/.config/bin
fish_add_path $HOME/.nvm/versions/node/v18.18.0/bin
# fish_add_path $HOME/.pyenv/shims
fish_add_path $HOME/.cargo/bin

# init prompt, z and pyenv
starship init fish | source
zoxide init fish | source
# pyenv init - | source

# fish colors
set -U fish_color_autosuggestion black
set -U fish_color_command normal
set -U fish_color_error red
set -U fish_color_param cyan
set -U fish_color_redirections yellow
set -U fish_color_terminators white
set -U fish_color_valid_path green

# key bindings
function fish_user_key_bindings
  bind \c] peco_select_ghq      # Ctrl-]
  bind \cr peco_select_history  # Ctrl-r
  bind \co 'ranger'
end

# importing common aliases
source ~/.config/fish/aliases

# private tokens
source ~/.config/fish/tokens.fish

# abbr's 
abbr tn "tmux new -s (pwd | sed 's/.*\///g')"

# rbenv 
status --is-interactive; and rbenv init - fish | source
set -x LDFLAGS "-L$(brew --prefix openssl)/lib -L$(brew --prefix readline)/lib -L$(brew --prefix libyaml)/lib -L$(brew --prefix gmp)/lib"
set -x CPPFLAGS "-I$(brew --prefix openssl)/include -I$(brew --prefix readline)/include -I$(brew --prefix libyaml)/include -I$(brew --prefix gmp)/include"


switch (uname)
  case Linux
    # commands for Linux go here
    # start X at login
    if status --is-login
        if test -z "$DISPLAY" -a $XDG_VTNR = 1
            exec startx
        end
    end
end


# Added by Antigravity CLI installer
set -gx PATH "/Users/jatin/.local/bin" $PATH
