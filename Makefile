PREFIX ?= $(HOME)/.local

build:
	juliac \
		--output-exe pluto-notebook \
		--experimental \
		.

install: build
	cp pluto-notebook $(PREFIX)/bin/pluto-notebook

clean:
	rm -fr bin lib share
	rm -f core*

.PHONY: build clean
