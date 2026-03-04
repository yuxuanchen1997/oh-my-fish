function __hg_find_root -d "Find the root of the Mercurial repository"
  set -l dir $PWD
  while true
    if test -d "$dir/.hg"
      echo $dir
      return 0
    end
    set -l parent (string replace -r '/[^/]*$' '' $dir)
    if test "$parent" = "$dir"
      return 1
    end
    set dir $parent
  end
end
