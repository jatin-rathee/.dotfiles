function t --description "Connect to a tmux session via sesh (picker with no args, zoxide query with args)"
    if test (count $argv) -eq 0
        sesh picker -i
    else
        set -l target (zoxide query $argv)
        if test -n "$target"
            sesh connect "$target"
        end
    end
end
