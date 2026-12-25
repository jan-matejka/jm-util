set up a fake man that prints how it was called, ahead of the real one on
PATH::

  $ mkdir bin
  $ cat >bin/man <<'EOF'
  > #!/bin/sh
  > printf 'man'; printf ' [%s]' "$@"; echo
  > EOF
  $ chmod +x bin/man
  $ export PATH=$PWD/bin:$PATH

gytr-alias called directly shows its man page and fails::

  $ gytr-alias x
  man [gytr-alias]
  [1]

gytr-alias rejects a name it has no mapping for::

  $ ln -s $PPATH/gytr-alias bin/gytr-nope
  $ gytr-nope x
  gytr-nope: fatal: Unknown alias=gytr-nope
  [2]
