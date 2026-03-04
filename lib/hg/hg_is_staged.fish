function hg_is_staged -d "Check if repo has staged changes"
  # Mercurial does not have a staging area; all tracked modifications
  # are included in the next commit automatically.
  false
end
