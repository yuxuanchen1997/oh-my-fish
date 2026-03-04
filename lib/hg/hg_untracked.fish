function hg_untracked -d "Print list of untracked files"
  hg_is_worktree; and begin
    command hg status -u --no-status 2>/dev/null
  end
end
