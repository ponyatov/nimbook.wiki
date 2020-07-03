# метаоперация `eval`
## вычисление в [[контексте|контекст]]

```py
Primitive(item).eval(ctx) -> Primitive(item)
```
но
```py
Symbol(item).eval(ctx) -> ctx[item] | Error('symbol not found')
```
Оператор `=` вычисляется **мутабельно** с изменением контекста:
```py
op('=') // A // B -> B, ctx[A] = B.eval(ctx)
```
при этом возможен вариант с предвычислением `A`:
```py
op('=') // A // B -> B, ctx[A.eval(ctx)] = B.eval(ctx)
```

