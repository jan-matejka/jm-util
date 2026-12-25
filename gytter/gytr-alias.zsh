#!/usr/bin/env zsh

SELF="${0##*/}"
. jm_prelude
set -e

# Rejected designs:
# 1. Symlink the aliases during build to the command directly.
#    Would not enable use to fake the mapped command by shadowing it in PATH.
#
# 2. Make a wrapper for each alias. Would solve 1. but violate DRY.
#
# Furthermore:
# 3. This allows us to potentially add user configurable aliases.
#
# However:
# 4. Seems like a more general alias design would be desirable.
#    See also jm-alias.
#
#    If jm-aliases was configurable instead of hardcoded, we could just
#    drop gytr specific default aliases into /etc/gytr/alias.d/gytr.conf or
#    some such, perchance.

# gytr-<alias> symlinks to gytr-alias; exec the command it maps to
declare -A amap=(
  gytr-cl gytr-clone
  gytr-l  gytr-log
  gytr-ft gytr-feature
  gytr-fx gytr-fix
  gytr-rf gytr-refactor
  gytr-td gytr-todo
)

if [[ $SELF == gytr-alias ]]; then
  man $SELF || :
  exit 1
fi

cmd=${amap[$SELF]:-}
if [[ -z $cmd ]]; then
  f-msg "Unknown alias=${SELF}"
  exit 2
fi

exec $cmd "$@"
