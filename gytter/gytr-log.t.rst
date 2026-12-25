.. Note: gytr-log colorizes its output when stdout is a terminal. dram's
   captured output isn't a tty, so these tests actually run uncolored,
   but lines that would contain color escape codes when run
   interactively are still matched with (re) patterns loose enough to
   not care about exact codes/positions -- only that the meaningful text
   is present -- so they stay correct either way.

isolate from the user's and system git config::

  $ export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1

gytr-log shows each commit's position relative to the current branch, using
git's own rev-spec notation::

  $ git init -q -b master ./
  $ git config --local init.defaultBranch master
  $ git config --local user.name "John"
  $ git config --local user.email "john@example.com"
  $ touch a && git add a && git commit -qam "commit 1"
  $ touch b && git add b && git commit -qam "commit 2"
  $ touch c && git add c && git commit -qam "commit 3"
  $ gytr-log --all
  .*master.*commit 3.* (re)
  .*master~1.*commit 2.* (re)
  .*master~2.*commit 1.* (re)

gytr-log -h still prints a plain, uncolored hash list::

  $ gytr-log -h --all | awk 1
  [0-9a-f]{40} (re)
  [0-9a-f]{40} (re)
  [0-9a-f]{40} (re)

A commit reached only via a merge's non-first parent gets a correct
branch^2-style label instead of a blank or fabricated one::

  $ git checkout -qb feature HEAD~1
  $ touch feature-file && git add feature-file && git commit -qam "feature commit"
  $ git checkout -q master
  $ git merge -q --no-ff feature -m "merge feature"
  $ gytr-log --all
  .*master.*merge feature.* (re)
  .* (re)
  .*master\^2.*feature commit.* (re)
  .*master~1.*commit 3.* (re)
  .* (re)
  .*master~2.*commit 2.* (re)
  .*master~3.*commit 1.* (re)

With no args, gytr-log shows the full log when the current branch is the
repo's default branch::

  $ gytr-log
  .*master.*merge feature.* (re)
  .* (re)
  .*master\^2.*feature commit.* (re)
  .*master~1.*commit 3.* (re)
  .* (re)
  .*master~2.*commit 2.* (re)
  .*master~3.*commit 1.* (re)

And restricts to commits unique to the current branch when it differs
from the default branch, plus one commit of context past the branch
point (default~1..)::

  $ git checkout -qb another
  $ touch another-file && git add another-file && git commit -qam "another commit"
  $ gytr-log
  .*another.*another commit.* (re)
  .*another~1.*master.*merge feature.* (re)
  .*another~1\^2.*feature.*feature commit.* (re)

gytr-log warns when init.defaultBranch does not exist, and overrides it with
its contravariant (main <-> master) when that exists::

  $ git init -q -b master fallback && cd fallback
  $ git config --local user.name "John"
  $ git config --local user.email "john@example.com"
  $ git commit -q --allow-empty -m "commit 1"
  $ git commit -q --allow-empty -m "commit 2"
  $ git checkout -qb topic
  $ git commit -q --allow-empty -m "topic commit"
  $ git config --local init.defaultBranch main
  $ gytr-log
  gytr-log: warning: init.defaultBranch=main does not exist
  gytr-log: warning: overriding init.defaultBranch to its contravariant=master
  .*topic.*topic commit.* (re)
  .*topic~1.*master.*commit 2.* (re)

It only warns when the contravariant does not exist either::

  $ git branch -qm master trunk
  $ gytr-log --all >/dev/null
  gytr-log: warning: init.defaultBranch=main does not exist

or when init.defaultBranch has no contravariant::

  $ git config --local init.defaultBranch other
  $ gytr-log --all >/dev/null
  gytr-log: warning: init.defaultBranch=other does not exist
  $ cd ..

With init.defaultBranch unset, it falls back to git's own default (git var
GIT_DEFAULT_BRANCH), the branch git init creates::

  $ git init -q builtin && cd builtin
  $ git config --local user.name "John"
  $ git config --local user.email "john@example.com"
  $ git commit -q --allow-empty -m "commit 1"
  $ git commit -q --allow-empty -m "commit 2"
  $ git checkout -qb topic
  $ git commit -q --allow-empty -m "topic commit"
  $ gytr-log
  .*topic.*topic commit.* (re)
  .*topic~1.*commit 2.* (re)
  $ cd ..

gytr l is an alias for gytr-log::

  $ mkdir fake
  $ cat >fake/gytr-log <<'EOF'
  > #!/bin/sh
  > printf 'gytr-log'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x fake/gytr-log
  $ PATH=$PWD/fake:$PATH gytr l x 'y z'
  gytr-log [x] [y z]
