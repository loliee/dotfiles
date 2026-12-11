complete -c git-rmb -f
complete -c git-rmb -s f -l force -d "Delete without confirmation"
complete -c git-rmb -s n -l dry-run -d "List what would be deleted"
# fish bridges `git rmb` to the lines above only for a git-rmb executable in PATH, not a function
complete -c git -f -n '__fish_git_using_command rmb' -a '(__fish_git_complete_custom_command rmb)'
