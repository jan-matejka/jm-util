set up fake commands that print how they were called, ahead of the real
ones on PATH::

  $ mkdir bin
  $ for c in clone log feature fix refactor todo; do
  >   cat >bin/gytr-$c <<EOF
  > #!/bin/sh
  > printf '%s' gytr-$c; printf ' [%s]' "\$@"; echo
  > EOF
  >   chmod +x bin/gytr-$c
  > done
  $ export PATH=$PWD/bin:$PATH

each gytr-<alias> is a symlink to gytr-alias::

  $ for a in cl l ft fx rf td; do readlink $PPATH/gytr-$a; done
  gytr-alias
  gytr-alias
  gytr-alias
  gytr-alias
  gytr-alias
  gytr-alias

and execs the command it maps to, passing its arguments through::

  $ gytr-cl x 'y z'
  gytr-clone [x] [y z]
  $ gytr-l x
  gytr-log [x]
  $ gytr-ft x
  gytr-feature [x]
  $ gytr-fx x
  gytr-fix [x]
  $ gytr-rf x
  gytr-refactor [x]
  $ gytr-td x
  gytr-todo [x]

gytr <alias> reaches the mapped command through the alias::

  $ gytr cl x
  gytr-clone [x]

gytr-alias rejects a name it has no mapping for::

  $ gytr-alias x
  gytr-alias: fatal: Unknown alias=gytr-alias
  [1]
