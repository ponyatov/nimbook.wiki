# `NimGW` кросс-компиляция для Windows

https://github.com/ponyatov/nimgw

Для кросс-компиляции под Windows `win32`/`win64` используя Linux в качестве рабочей станции нужно установить пакет `mingw-i686` и настроить транслятор Nim:

```make
# Makefile

NIMBLE = $(HOME)/.nimble/bin/nimble
NIM    = $(HOME)/.nimble/bin/nim

all: hello.exe

%.exe: src/%.nim Makefile src/nim.cfg
	nimble build
	wine $@

.PHONY: install
install: debian $(NIMBLE)

.PHONY: debian
debian:
	sudo dpkg --add-architecture i386
	sudo apt update
	sudo apt install -u `cat apt.txt`

$(NIMBLE):
	curl https://nim-lang.org/choosenim/init.sh -sSf | sh
```
```
# apt.txt
git make build-essential
gcc-mingw-w64-i686
wine32:i386
```
```nim
# src/nim.cfg
-d:mingw --cpu:i386

@if unix and mingw:

  # Cross compile for Windows from Linux/OSX using MinGW
  i386.windows.gcc.exe = "i686-w64-mingw32-gcc"
  i386.windows.gcc.linkerexe = "i686-w64-mingw32-gcc"
  i386.windows.gcc.cpp.exe = "i686-w64-mingw32-g++"
  i386.windows.gcc.cpp.linkerexe = "i686-w64-mingw32-g++"

  amd64.windows.gcc.exe = "x86_64-w64-mingw32-gcc"
  amd64.windows.gcc.linkerexe = "x86_64-w64-mingw32-gcc"
  amd64.windows.gcc.cpp.exe = "x86_64-w64-mingw32-g++"
  amd64.windows.gcc.cpp.linkerexe = "x86_64-w64-mingw32-g++"

  os = windows

  gcc.options.linker = ""
  gcc.cpp.options.linker = ""

@end
```

## [[hello|NimGW/hello]]
