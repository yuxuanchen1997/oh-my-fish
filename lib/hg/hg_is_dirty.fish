function hg_is_dirty -d "Check if there are changes to tracked files"
  hg_is_worktree; and begin
    command hg status -mard 2>/dev/null | string length -q
  end
end
