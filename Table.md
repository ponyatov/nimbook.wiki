# `Table`

https://nim-lang.org/docs/tables.html

Таблица, словарь (dict) в Python, ассоциативный массив.

Хэш-таблица хранит данные неупорядоченно, используя для адресации *ключи* произвольного типа.

```nim
import tables
from sequtils import zip

let
  names = ["John", "Paul", "George", "Ringo"]
  years = [1940, 1942, 1943, 1940]

var beatles = initTable[string, int]()

for pairs in zip(names, years):
  let (name, birthYear) = pairs
  beatles[name] = birthYear

echo beatles
# {"George": 1943, "Ringo": 1940, "Paul": 1942, "John": 1940}
```

