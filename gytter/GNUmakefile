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
