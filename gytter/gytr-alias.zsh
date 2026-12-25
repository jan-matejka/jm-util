#!/usr/bin/env zsh

SELF="${0##*/}"
. jm_prelude
set -e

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
