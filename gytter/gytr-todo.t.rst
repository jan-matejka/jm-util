gytr td is an alias for gytr-todo::

  $ mkdir fake
  $ cat >fake/gytr-todo <<'EOF'
  > #!/bin/sh
  > printf 'gytr-todo'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x fake/gytr-todo
  $ PATH=$PWD/fake:$PATH gytr td x 'y z'
  gytr-todo [x] [y z]
