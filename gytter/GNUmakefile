include ../common.mk

check: dram_check

# aliases are the keys of the map in gytr-alias.zsh, each a symlink to gytr-alias
aliases = $(shell sed -n 's/^  \(gytr-[^ ]*\) .*/\1/p' gytr-alias.zsh)

build: $(patsubst %,$(b_bin_dir)/%,$(aliases))
install: $(patsubst %,$(i_bin_dir)/%,$(aliases))

$(patsubst %,$(b_bin_dir)/%,$(aliases)): $(b_bin_dir)/gytr-alias

	ln -sf gytr-alias $@

$(patsubst %,$(i_bin_dir)/%,$(aliases)): $(i_bin_dir)/gytr-alias

	ln -sf gytr-alias $@

# alias man pages link to the mapped command's man page, where one exists
alias_pairs = $(shell sed -n 's/^  \(gytr-[^ ]*\) *\(gytr-[^ ]*\)$$/\1:\2/p' gytr-alias.zsh)
alias_man   = $(word 1,$(subst :, ,$(1))).1
cmd_man     = $(word 2,$(subst :, ,$(1))).1

define alias_man_rules
$$(b_man1_dir)/$(call alias_man,$(1)): $$(b_man1_dir)/$(call cmd_man,$(1))

	ln -sf $(call cmd_man,$(1)) $$@

$$(i_man_dir)/$(call alias_man,$(1)): $$(i_man_dir)/$(call cmd_man,$(1))

	ln -sf $(call cmd_man,$(1)) $$@

build: $$(b_man1_dir)/$(call alias_man,$(1))
install: $$(i_man_dir)/$(call alias_man,$(1))
endef

$(foreach p,$(alias_pairs),$(if $(filter $(call cmd_man,$(p)),$(mod_mans)),$(eval $(call alias_man_rules,$(p)))))
