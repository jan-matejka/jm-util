gytr fx is an alias for gytr-fix::

  $ mkdir fake
  $ cat >fake/gytr-fix <<'EOF'
  > #!/bin/sh
  > printf 'gytr-fix'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x fake/gytr-fix
  $ PATH=$PWD/fake:$PATH gytr fx x 'y z'
  gytr-fix [x] [y z]
