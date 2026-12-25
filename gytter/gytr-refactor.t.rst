gytr rf is an alias for gytr-refactor::

  $ mkdir fake
  $ cat >fake/gytr-refactor <<'EOF'
  > #!/bin/sh
  > printf 'gytr-refactor'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x fake/gytr-refactor
  $ PATH=$PWD/fake:$PATH gytr rf x 'y z'
  gytr-refactor [x] [y z]
