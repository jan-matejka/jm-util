include ../common.mk

check: dram_check

# aliases are the keys of the map in git-alias.zsh, each a symlink to git-alias
aliases = $(shell sed -n 's/^  \(gytr-[^ ]*\) .*/\1/p' git-alias.zsh)

build: $(patsubst %,$(b_bin_dir)/%,$(aliases))
install: $(patsubst %,$(i_bin_dir)/%,$(aliases))

$(patsubst %,$(b_bin_dir)/%,$(aliases)): $(b_bin_dir)/git-alias

	ln -sf git-alias $@

$(patsubst %,$(i_bin_dir)/%,$(aliases)): $(i_bin_dir)/git-alias

	ln -sf git-alias $@
