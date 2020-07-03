# метаоперация `eval`
## вычисление в [[контексте|контекст]]

```py
Primitive(item).eval(ctx) -> Primitive(item)
```
но
```py
Symbol(item).eval(ctx) -> ctx[item] | Error('symbol not found')
```

