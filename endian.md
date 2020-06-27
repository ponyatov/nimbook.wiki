#  little/bigendian
## порядок байт в машинном слове, и поддержка реордеринга в Nim

https://nim-lang.org/docs/endians.html

TigorСегодня, в 22:53

Превосходно
```nim
  var mseq = @[byte 1, 2, 3, 4]
  var rmseq = mseq.reversed()
  var intVal = cast[ptr int32](addr(rmseq[0]))[]
  var intVal2 = uint32.fromBytesBE(mseq)
  assert intVal == 16909060
  assert intVal2 == 16909060
```
Быстро и просто
два варианта, `std` вариант и `endian2` вариант
