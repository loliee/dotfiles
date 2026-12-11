function git-rmb -d "Delete the branches merged into main, with their worktrees"
    argparse f/force n/dry-run -- $argv
    or return 1

    set -l current (git rev-parse --show-toplevel)
    or return 1
    set -l main_worktree (git worktree list --porcelain | string replace -rf '^worktree ' '')[1]
    set -l branches
    set -l worktrees

    for line in (git for-each-ref --merged main --format '%(refname:short)%(if)%(worktreepath)%(then)%09%(worktreepath)%(end)' refs/heads)
        set -l fields (string split \t -- $line)
        test $fields[1] = main
        and continue
        if contains -- "$fields[2]" $current $main_worktree
            print-warn "Skip $fields[1]: checked out in $fields[2]"
            continue
        end
        set -a branches $fields[1]
        set -a worktrees "$fields[2]"
        echo $fields
    end

    set -q branches[1]
    or return 0
    set -q _flag_dry_run
    and return 0
    if not set -q _flag_force
        read -l -P 'Delete these branches and their worktrees? [y/N] ' answer
        or return 1
        string match -qir '^y(es)?$' -- $answer
        or return 1
    end

    # Frees the branches whose worktree directory is already gone
    git worktree prune
    for i in (seq (count $branches))
        if test -d "$worktrees[$i]"
            git worktree remove $worktrees[$i]
            or continue
        end
        # Not -d: it compares to the upstream or HEAD, and --merged main already proved the merge
        git branch -D $branches[$i]
    end
end
