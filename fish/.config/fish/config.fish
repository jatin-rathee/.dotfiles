set -g fish_greeting # disable fish greeting

# Environment variables
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
set -gx EDITOR vim
set -gx DOCKER_HOST "unix://$HOME/.colima/default/docker.sock"

# fzf defaults (fd + bat)
set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --follow --exclude .git"
set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -gx FZF_ALT_C_COMMAND "fd --type d --hidden --follow --exclude .git"
set -gx FZF_DEFAULT_OPTS "--tmux=center,80%,60% --height=60% --layout=reverse --border=rounded --color=fg:#f8f8f2,bg:#282a36,hl:#bd93f9,fg+:#f8f8f2,bg+:#44475a,hl+:#bd93f9,info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6,marker:#ff79c6,spinner:#ffb86c,header:#6272a4,border:#6272a4"
set -gx FZF_CTRL_T_OPTS "--border-label=' Files ' --preview 'bat -n --color=always --line-range :200 {}'"
set -gx FZF_CTRL_R_OPTS "--border-label=' History ' --prompt='❯ '"

# PATH: Homebrew goes into $PATH itself (-P), not fish_user_paths, which always
# outranks $PATH and would shadow mise. mise activate below then prepends its tools.
switch (uname)
    case Darwin
        fish_add_path -gP /opt/homebrew/bin /opt/homebrew/sbin
end

fish_add_path -g \
    "$PNPM_HOME" \
    "$HOME/.config/bin" \
    "$HOME/.cargo/bin" \
    "$HOME/.local/bin"

if status is-interactive
    # Syntax colors (sets globals, shadowing any stale universal fish_color_*)
    fish_config theme choose "Dracula Official"

    # Prompt, directory jumper, fuzzy finder, history, runtime manager
    # Activate mise after PATH setup so managed runtimes precede Homebrew binaries.
    mise activate fish | source
    starship init fish | source
    zoxide init fish | source
    fzf --fish | source

    # Key bindings
    if string match -q '4.*' $version
        bind ctrl-\] fzf_select_ghq
        bind ctrl-o 'yy; commandline -f repaint'
    else
        bind \c] fzf_select_ghq
        bind \co 'yy; commandline -f repaint'
    end

    source ~/.config/fish/aliases
    test -r ~/.config/fish/tokens.fish; and source ~/.config/fish/tokens.fish
end

# Machine-specific settings live in local.fish (gitignored, optional)
test -r ~/.config/fish/local.fish; and source ~/.config/fish/local.fish

# GitHub Packages auth for @razorpay/* (.npmrc reads ${GITHUB_ACCESS_TOKEN}); gh keeps this token fresh
set -gx GITHUB_ACCESS_TOKEN (gh auth token -u jatinrathee 2>/dev/null)
