SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: default clean

default: output/simpsons_paradox.html

output/simpsons_paradox.html: ../bin/insert-links-and-images input
	mkdir -p output
	../bin/insert-links-and-images input/simpsons_paradox.html > output/simpsons_paradox.html
	cp input/simpsons_paradox.png output/simpsons_paradox.png
	diff expected_output/simpsons_paradox.html output/simpsons_paradox.html

clean:
	git clean -fdX

