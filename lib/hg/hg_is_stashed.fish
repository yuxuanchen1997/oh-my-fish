function hg_is_stashed -d "Check if repo has shelved changes"
  set -l root (__hg_find_root)
  test -z "$root"; and return 1

  # Check for shelved patches without spawning hg
  test -d "$root/.hg/shelved"
    and test -n (command ls "$root/.hg/shelved/"*.patch 2>/dev/null)
end
