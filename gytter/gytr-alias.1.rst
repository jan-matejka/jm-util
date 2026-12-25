gytr-alias
##########

Short Aliases For gytr Commands
-------------------------------

:Manual section: 1
:Date: 2026-12-25
:Author: Jan Matějka jan@matejka.ninja
:Manual group: jm-util manual

SYNOPSIS
========

gytr-<alias> [<args>]

DESCRIPTION
===========

Each ``gytr-<alias>`` is a symlink to ``gytr-alias``, which execs the
command the alias maps to, passing ``<args>`` through::

  gytr-cl -- gytr-clone
  gytr-l  -- gytr-log
  gytr-ft -- gytr-feature
  gytr-fx -- gytr-fix
  gytr-rf -- gytr-refactor
  gytr-td -- gytr-todo

The mapped command is looked up on ``PATH``.

Called directly as ``gytr-alias``, it shows this manual page.

EXIT STATUS
===========

1 when called directly.

2 when called through a name it has no mapping for.

Otherwise, the exit status of the mapped command.

.. include:: ../core/common-foot.rst
