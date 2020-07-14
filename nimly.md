# `nimly` Nim lex/yacc
## создание текстовых парсеров

https://github.com/loloiccl/nimly

Библиотека `nimly` обеспечиваюет функционал lex/yacc для написания парсеров разнообразных синтаксисов для ввода данных в ASCII формате. Она работает в режиме компиляции языка Nim, поэтому не требует использования внешних утилит и дополнительных вызовов.

### макрос `niml`

создает *лексер*: часть парсера, который объединяет отдельные символ в *токены*, имеющие строкое значение, тип (и информацию о строке и имени файла)

метасимволы в регуляных выражениях:

|||
|-|-|
| `\` | escape character |
| `.` | match with any charactor |
| `[` | start of character class |
| `|` | means or |
| `(` | start of subpattern |
| `)` | end of subpattern |
| `?` | 0 or 1 times quantifier |
| `*` | 0 or more times quantifire |
| `+` | 1 or more times quantifire |
| `{` | {n,m} is n or more and m or less times quantifire |

метасимволы в `[ ]` группах:

|||
|-|-|
| `\` | escape character |
| `^` | negate character (only in first position) |
| `]` | end of this class |
| `-` | specify character range (.. can be used instead of this) |

короткие аналоги наборам символов:

|||
|-|-|
| `\d` | `[0..9]` |
| `\D` | `[^0..9]` |
| `\s` | `[ \t\n\r\f\v]` |
| `\S` | `[^ \t\n\r\f\v]` |
| `\w` | `[a..zA..Z0..9_]` |
| `\w` | `[^a..zA..Z0..9_]` |
