function fzf_select_ghq --description "Fuzzy-find a ghq repository and cd into it"
    set -l query (commandline)
    set -l line (ghq list -p | fzf --query "$query" --preview 'eza --tree --level=2 --icons --color=always {}')
    if test -n "$line"
        cd -- "$line"
        commandline -f repaint
    end
end
