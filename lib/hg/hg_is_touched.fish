function hg_is_touched -d "Check if repo has any changes"
  hg_is_worktree; and begin
    command hg status -mard 2>/dev/null | string length -q
  end
end
