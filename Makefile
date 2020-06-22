
.PHONY: all
all: wiki
	cp Makefile ../mak.wik

.PHONY: wiki
wiki:
	git fetch gh
