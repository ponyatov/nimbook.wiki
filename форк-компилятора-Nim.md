# форк компилятора Nim

* https://github.com/nim-lang/compilerdev/
* [Internals of the Nim Compiler](https://nim-lang.org/docs/intern.html)

Столкнушись с рядом косяков по кросс-компиляции в версии 1.2.4, пришлось сделать собственный форк самого компилятора `nim`, чтобы сделать кое-какие правки специально для использования `nim` *прежде всего как кросс-компилятора*. Подробнее причины и подходы описаны в 
<br>https://github.com/ponyatov/Nim/blob/ponyatov-cross/cross.md
* максимальная POSIX-совместимость, следование применению утилит и шаблонам скриптов сборки, принятым в разработке OpenSource
* ориентация на GNU toolchain с приоритетом на кросс-компиляцию (Clang/LLVM в перспективе)
* поддержка embedded-платформ, и unikernel для распределенных систем

***

Здесь будет описано, как удобно организовать проект, и какие есть тонкости в коде, тестировании, и взаимодействии с основной командой разработки. 

Прежде всего, у вас должен быть аккаунт на GitHub:
* перейдите в головной проект компилятора https://github.com/nim-lang/Nim
* выбирите ветку разработки branch:`devel` -- это важно, так как никто естественно не будет вливать ваши pull requestы в master-ветку без дополнительного тестирования
* в правом верхнем углу нажмите кнопку [Fork], выберите свой аккаунт на гитхабе в выпадающем окне -- будет создана **форк**-репа основного проекта на вашем аккаунте, с ёё помощью вы будете синхронизироваться с основной веткой разработки, сравнивать исходники, и посылать запросы на добавление ваших правок в основной проект (pull requestы)
* склонируйте полученную репу (вашу но с devel-веткой!) в локальный $HOME-каталог
```
ponyatov@debian:~$ git clone -o gh git@github.com:ponyatov/Nim.git
Клонирование в «Nim»…
remote: Enumerating objects: 125051, done.
remote: Total 125051 (delta 0), reused 0 (delta 0), pack-reused 125051
Получение объектов: 100% (125051/125051), 90.54 MiB | 936.00 KiB/s, готово.
Определение изменений: 100% (96011/96011), готово.
Распаковка файлов: 100% (2568/2568), готово.

ponyatov@debian:~$ cd Nim
ponyatov@debian:~/Nim$ git branch -v
* devel f926dc53f Add all missing css properties to dom.nim. (#14825)
```
* **создайте собственную именную ветку разработки** в виде `username-hacking` и залейте ёё на свой github-аккаунт:
```
ponyatov@debian:~/Nim$ git checkout -b ponyatov-cross
Переключено на новую ветку «ponyatov-cross»

ponyatov@debian:~/Nim$ git push -v -u gh ponyatov-cross
Отправка в git@github.com:ponyatov/Nim.git
Всего 0 (изменения 0), повторно использовано 0 (изменения 0)
remote: 
remote: Create a pull request for 'ponyatov-cross' on GitHub by visiting:
remote:      https://github.com/ponyatov/Nim/pull/new/ponyatov-cross
remote: 
To github.com:ponyatov/Nim.git
 * [new branch]          ponyatov-cross -> ponyatov-cross
updating local tracking ref 'refs/remotes/gh/ponyatov-cross'
Ветка «ponyatov-cross» отслеживает внешнюю ветку «ponyatov-cross» из «gh».
updating local tracking ref 'refs/remotes/gh/ponyatov-cross'

ponyatov@debian:~/Nim$ git remote -v
gh      git@github.com:ponyatov/Nim.git (fetch)
gh      git@github.com:ponyatov/Nim.git (push)

ponyatov@debian:~/Nim$ git branch -a
  devel
* ponyatov-cross
  remotes/gh/HEAD -> gh/devel
  remotes/gh/allow_vm_in_nkRecWhen
  remotes/gh/araq-adapt
  remotes/gh/araq-async-refactoring
...
  remotes/gh/devel
...
  remotes/gh/master
...
```
* для рабочих правок, которые не публикуются, но желательно сохранение промежуточных состояний проекта, и для синхронизации рабочего проекта между несколькими компьютерами я использую shadow-ветки на [bitbucket](https://bitbucket.org/):
```
ponyatov@debian:~/Nim$ git remote add bb git@bitbucket.org:ponyatov/nim.git

ponyatov@debian:~/Nim$ git checkout -b ponyatov-shadow
Переключено на новую ветку «ponyatov-shadow»

ponyatov@debian:~/Nim$ git push -v -u bb ponyatov-shadow
Отправка в git@bitbucket.org:ponyatov/nim.git
Перечисление объектов: 119052, готово.
Подсчет объектов: 100% (119052/119052), готово.
При сжатии изменений используется до 8 потоков
Сжатие объектов: 100% (26588/26588), готово.
Запись объектов: 100% (119052/119052), 85.90 MiB | 106.00 KiB/s, готово.
Всего 119052 (изменения 91607), повторно использовано 119052 (изменения 91607)
remote: Resolving deltas: 100% (91607/91607), done.
remote: Checking connectivity: 119052, done.
To bitbucket.org:ponyatov/nim.git
 * [new branch]          ponyatov-shadow -> ponyatov-shadow
Ветка «ponyatov-shadow» отслеживает внешнюю ветку «ponyatov-shadow» из «bb».
updating local tracking ref 'refs/remotes/bb/ponyatov-shadow'
```
сохранить `-cross` ветку тоже не помешает:
```
ponyatov@debian:~/Nim$ git checkout ponyatov-cross
Переключено на ветку «ponyatov-cross»
Ваша ветка обновлена в соответствии с «gh/ponyatov-cross».

ponyatov@debian:~/Nim$ git push -v bb ponyatov-cross
Отправка в git@bitbucket.org:ponyatov/nim.git
Всего 0 (изменения 0), повторно использовано 0 (изменения 0)
remote: 
remote: Create pull request for ponyatov-cross:
remote:   https://bitbucket.org/ponyatov/nim/pull-requests/new?source=ponyatov-cross&t=1
remote: 
To bitbucket.org:ponyatov/nim.git
 * [new branch]          ponyatov-cross -> ponyatov-cross
updating local tracking ref 'refs/remotes/bb/ponyatov-cross'
```

## bootstrap-версия компилятора для раскрутки

https://github.com/nim-lang/csources

Nim написан на Nim. Репозиторий `csources` содержит относительно старую минимальную версию компилятора, оттрансилированную в Си-код, и упакованную в отдельный репозиторий со скриптами сборки для MinGW и GNU gcc. Скрипты сборки сгенерированы автоматически утилитой `tools/niminst`, используются наборы из нескольких десятков файлов, с неясными зависимостями. Поскольку сборка bootstrap-компилятора не предполагает кросс-компиляцию (MinGW/Linux?), заморачиваться с написанием cross Makefile пока не планируется.

```sh
~/Nim: make build
```
```
git clone -v --depth 1 https://github.com/nim-lang/csources.git
Клонирование в «csources»…
POST git-upload-pack (180 bytes)
POST git-upload-pack (189 bytes)
remote: Enumerating objects: 1802, done.
remote: Counting objects: 100% (1802/1802), done.
remote: Compressing objects: 100% (537/537), done.
remote: Total 1802 (delta 1542), reused 1387 (delta 1263), pack-reused 0
Получение объектов: 100% (1802/1802), 8.67 MiB | 624.00 KiB/s, готово.
Определение изменений: 100% (1542/1542), готово.
Распаковка файлов: 100% (10876/10876), готово.
```
Удачно, но предусмотрена сборка через `csources/makefile`, в том числе мы можем переопределить несколько переменных, управляющих выбором компилятора и его параметров:
```
# Nim/Makefile
bin/koch: csources/makefile
	cd csources ; CC=$(CC) CFLAGS=-march=native $(MAKE) -j$(CORES)
```
```
cd csources ; CC=x86_64-linux-gnu-gcc CFLAGS=-march=native make -j8
make[1]: вход в каталог «/home/ponyatov/Nim/csources»
x86_64-linux-gnu-gcc -march=native -Ic_code -w -O3 -fno-strict-aliasing   -c -o c_code/1_2/stdlib_tables.nim.o c_code/1_2/stdlib_tables.nim.c
x86_64-linux-gnu-gcc -march=native -Ic_code -w -O3 -fno-strict-aliasing   -c -o c_code/2_2/options.nim.o c_code/2_2/options.nim.c
x86_64-linux-gnu-gcc -march=native -Ic_code -w -O3 -fno-strict-aliasing   -c -o c_code/2_2/extccomp.nim.o c_code/2_2/extccomp.nim.c
x86_64-linux-gnu-gcc -march=native -Ic_code -w -O3 -fno-strict-aliasing   -c -o c_code/2_2/commands.nim.o c_code/2_2/commands.nim.c
```
