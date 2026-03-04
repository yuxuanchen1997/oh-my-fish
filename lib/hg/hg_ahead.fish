function hg_ahead -a ahead behind diverged none -d "Check if current commit is unpublished"
  # Mercurial does not track ahead/behind relative to an upstream branch
  # the way git does.  Determining the commit phase (draft vs public)
  # requires spawning hg, which is too slow for a prompt.  Return the
  # "none" indicator to signal a clean working directory.
  test -n "$none"; and echo "$none"; or echo ""
end
