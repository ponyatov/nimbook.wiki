# Документирование кода на Nim

https://nim-lang.org/docs/docgen.html

```sh
~/hello$ nim doc -o:docs/hello.htm src/hello.html
```

```make
# Makefile
.PHONY: docs
docs:
	cd $@ ; find ../src -type f -regex .+.nim$$ | xargs -n1 -P0 nim doc 
```
* в `Makefile` группа `$$` заменяется на один `$` в команде -- regex конца строки
