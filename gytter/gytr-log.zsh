#!/usr/bin/env zsh

SELF="${0##*/}"
. jm_prelude
set -e

declare -A paargs
zparseopts -K -D -E -A paargs S: G: h

args=( --oneline --decorate --graph )

has_opt -S && args+=( -S ${paargs[-S]} --no-graph )
has_opt -G && args+=( -G ${paargs[-G]} --no-graph )
# -h is extra option; not in vanilla git
has_opt -h && args+=( --pretty=format:"%H" --no-graph )

function branch_exists {
  git show-ref --verify --quiet "refs/heads/$1"
}

cur=$(git branch --show-current)
def=$(git config get --default '' init.defaultBranch)
[[ -n $def ]] || def=$(git var GIT_DEFAULT_BRANCH)
[[ -n $def ]] || def=master
declare -A contra_def=( master main main master )
if ! branch_exists $def; then
  warning "init.defaultBranch=$def does not exist"
  if (( ${+contra_def[$def]} )) && branch_exists ${contra_def[$def]}; then
    def=${contra_def[$def]}
    warning "overriding init.defaultBranch to its contravariant=${def}"
  fi
fi

ref="refs/heads/$cur"
# cases:
# --grep <s>
# --grep <s> <rev-range>
# --grep <s> -- <path>
# -i <rev-range>
# general:
# --opt <arg>
# FIXME: There is no way to parse out rev-range while letting opts passthrough
# generically bc we don't know if <arg> is opt-val or narg.
if ! (( $# )); then
  if [[ $def != $cur ]]; then
    # include the tip of $def for context
    args+=( "${def}~1.." )
    # FIXME: ~1 may not exist
  fi
fi

# -h just wants a clean, scriptable hash list; leave it alone.
if has_opt -h; then
  exec git log $args $@
fi

args+=( --no-abbrev-commit )

ps_size=$(( 4 + 1 ))
if [[ $def == $cur ]]; then
  # add buffer for --graph merge lines
  # FIXME: midden ablaze
  ps_size=$(( ps_size + 14 ))
fi
lines=$(( $LINES - $ps_size ))
(( lines > 10 )) || lines=10

[[ -t 1 ]] && args+=( --color=always -$lines )

[[ -z ${PAGER:-} ]] && PAGER=cat

git log --color=auto $args $@ \
  | git name-rev --annotate-stdin --name-only --refs $ref --always \
  | $PAGER
