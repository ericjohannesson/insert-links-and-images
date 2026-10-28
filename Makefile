SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: default clean test install uninstall

default: bin

bin: src
	mkdir -p bin
	cp src/insert-links-and-images.sh bin/insert-links-and-images
	chmod +x bin/insert-links-and-images

test: bin tests
	cd tests
	make
	cd -

clean:
	git clean -fdX

install: bin
	mkdir -p ~/bin
	cp bin/* ~/bin/

uninstall:
	rm -f ~/bin/insert-links-and-images
