# `CountTable`

https://nim-lang.org/docs/tables.html

`CountTable` полезен для подсчета количества элементов некоторого контейнера (например, строки, последовательности или массива), поскольку это отображение, в котором *элементы являются ключами*, а число их вхождений -- значениями. Для этой цели удобен метод `toCountTable`:

```nim
import tables

let myString = "abracadabra"
let letterFrequencies = toCountTable(myString)
echo letterFrequencies
# 'a': 5, 'b': 2, 'c': 1, 'd': 1, 'r': 2}
```
