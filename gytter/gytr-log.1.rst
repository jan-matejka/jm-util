gytr-log
########

Compact Git Log
---------------

:Manual section: 1
:Date: 2026-12-25
:Author: Jan Matějka jan@matejka.ninja
:Manual group: jm-util manual

SYNOPSIS
========

gytr-log [-S <string>] [-G <regex>] [-h] [<git-log-args>]

Alias: ``gytr l``

DESCRIPTION
===========

Shows ``git log --oneline --decorate --graph`` with full commit hashes,
each annotated with its position relative to the current branch (``git
name-rev``), e.g. ``main~2`` or ``main^2``.

With no ``<git-log-args>`` on a branch other than ``init.defaultBranch``,
shows the commits since the default branch, plus the default branch's tip
for context (``<default>~1..``).

When stdout is a terminal, output is colored and limited to the number of
commits that fit the terminal height. Output goes through ``$PAGER``, or
``cat`` if it is unset.

Other ``<git-log-args>`` are passed through to git log.

OPTIONS
=======

-S <string>
  Like ``git log -S``. Disables ``--graph``.

-G <regex>
  Like ``git log -G``. Disables ``--graph``.

-h
  Print only full commit hashes, one per line, uncolored and without
  annotations. Not in vanilla git.

ENVIRONMENT
===========

PAGER
  Pager for the output. Defaults to ``cat``.

EXIT STATUS
===========

The exit status of git log, or of the pager.

.. include:: ../core/common-foot.rst
