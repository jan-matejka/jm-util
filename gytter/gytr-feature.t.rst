gytr ft is an alias for gytr-feature::

  $ mkdir fake
  $ cat >fake/gytr-feature <<'EOF'
  > #!/bin/sh
  > printf 'gytr-feature'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x fake/gytr-feature
  $ PATH=$PWD/fake:$PATH gytr ft x 'y z'
  gytr-feature [x] [y z]
