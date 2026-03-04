function hg_branch_name -d "Get current bookmark, branch, or short hash"
  set -l root (__hg_find_root)
  test -z "$root"; and return

  # Prefer active bookmark
  if test -f "$root/.hg/bookmarks.current"
    read -l bookmark < "$root/.hg/bookmarks.current"
    if test -n "$bookmark"
      echo $bookmark
      return
    end
  end

  # Then branch name (if not "default")
  if test -f "$root/.hg/branch"
    read -l branch < "$root/.hg/branch"
    if test -n "$branch" -a "$branch" != default
      echo $branch
      return
    end
  end

  # Fall back to short hash from dirstate
  if test -f "$root/.hg/dirstate"
    command dd if="$root/.hg/dirstate" bs=1 count=6 2>/dev/null \
      | command od -A n -t x1 2>/dev/null \
      | command tr -d ' \n' 2>/dev/null
    return
  end
end
