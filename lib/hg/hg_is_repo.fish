function hg_is_repo -d "Check if directory is a Mercurial repository"
  test -d .hg
  or __hg_find_root >/dev/null
end
