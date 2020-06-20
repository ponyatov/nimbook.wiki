# JavaScript backend

https://nim-lang.org/docs/backends.html

Руководство пользователя Nim описывает типичный вызов компилятора, используя команду `compile` или `c` для преобразования файла .nim в один или несколько файлов .c, которые затем компилируются с помощью платформенного компилятора Си в исполняемый двоичный файл. Однако есть другие команды для компиляции в C++, Objective-C или JavaScript. Как раз трансляция в JavaScript нам здесь и интересна -- писать и фронтенд и бэкенд на одном языке Nim.

## The JavaScript target

Nim can also generate JavaScript code through the `js` command.

Nim targets JavaScript 1.5 which is supported by any widely used browser. Since JavaScript does not have a portable means to include another module, Nim just generates a long .js file.

Features or modules that the JavaScript platform does not support are not available. This includes:

* manual memory management (alloc, etc.)
* casting and other unsafe operations (cast operator, zeroMem, etc.)
* file management
* most modules of the standard library
* proper 64 bit integer arithmetic
* unsigned integer arithmetic

However, the modules [[strutils]], [[math]], and [[times]] are available! To access the DOM, use the [[dom]] module that is only available for the JavaScript platform.

To compile a Nim module into a .js file use the js command; the default is a .js file that is supposed to be referenced in an .html file. However, you can also run the code with nodejs (http://nodejs.org):

```
~$ nim js -d:nodejs -r examples/hallo.nim
```
