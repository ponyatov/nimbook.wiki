# `memfiles` = mmap

https://nim-lang.org/docs/memfiles.html

* обеспечивает поддержку отображаемых в память файлов (Posix `mmap`) в разных операционных системах
* предоставляет быстрые итераторы по строкам и другим разделителям

```nim
type MemFile = object
  mem*: pointer ## указатель на область памяти, на которую отображен дисковый файл
  size*: int    ## размер файла фиксированный: mmap не поддерживает дозапись и усечение
```
слайс используется для адресации частей `MemFile` в итераторах:
```nim
type MemSlice = object
  data*: pointer ## указатель на область памяти (внутри MemFile)
  size*: int     ## размер области, байт
```
потоковая обёртка для побайтового чтения
```nim
type
  MemMapFileStream = ref MemMapFileStreamObj
  MemMapFileStreamObj = object of Stream
    mf: MemFile
    mode: FileMode   ## режим доступа к файлу
    pos: ByteAddress ## указатель чтения
```
