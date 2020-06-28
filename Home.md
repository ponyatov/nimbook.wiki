# Язык программирования Nim

wiki: https://github.com/ponyatov/nimbook/wiki<br>
patreon: https://www.patreon.com/dponyatov

```
(c) <authors> 2020 CC BY-SA
```

* [[README]]
  * [[Зачем и для кого эта книга]]
  * [[Учитесь по чужому исходному коду]]
  * [[Краткий обзор языка Nim]]
  * [[Заметки]]
* [[базовый минимум языка]]
  * [[установка транслятора Nim]]
  * [[Hello World]]
  * [[итераторы]]
  * [[модули]]
  * [[управление памятью в Nim]]
  * [[особенности ООП]]
    * [[наследование]]
    * [[alias-тип]]
    * [[distinct-тип]]
    * [[Variant]]-тип (tagged union)
  * [[pattern matching]]
  * [[FFI]] интерфейс с языками Си и JS
  * [[автоматическое форматировние|nimpretty]]
  * [[документирование кода|nimdoc]]
  * настройки компиляции в [[nim.cfg]]
  * [[little/bigendian|endian]] порядок байт в машинном слове
* [[наиболее часто используемые модули]]
  * [[logging]] запись логов
  * [[pylib]] фишки из Python реализованные на макросах
  * [[Linux-specific]]
  * [[NimGW]] кросс-компиляция для Windows
  * [[tcc]] ускорение компиляции до 10x
  * [[nyp]] Nim Yield Prolog
* [[многозадачность и потоки]]
  * [[процесс]]
  * [[поток]]
  * [[пул потоков]]
  * [[синхронизация]]
  * [[RPC]]
* [[сетевое программирование]]
  * [[сокеты и низкий уровень]]
  * [[Web]]
    * [[JavaScript backend]]
    * [[jester]]
* [[базы данных]]
  * [[ORM]]
    * [[norm]]
  * [[MySQL]]
    * [[миграция данных]]
  * [[sqlite]]
  * [[PostgreSQL]]
  * [[ODBC]]
  * key/value хранилища
    * [[Redis]]
  * [[GraphQL]]
  * [[IoDB]] движок потоковой/графовой базы данных для приложений IoT
* [[GUI]]: графический интерфейс пользователя
  * [[NiGui]]
  * [[NimboVision]] под ncurses/X11/GDI
* Реализация [[IDE]] на Nim
  * [[библиотеки редакторов для JS]]
  * [[текстовый редактор]]
* [[Интеграция]]
  * [[Python]]
    * [[Django]]
  * [[Telegram]]
  * [[Discord]]
  * [[PostgreSQL]]
* [[Программирование на сообщениях]]
  * [[настоящее чистое ООП]]
  * [[модель акторов]]
  * [[реактивное программирование]]
  * [[программирование распределённых систем]]
* [[программирование игр]]
  * [[SDL]]
* [[САПР]]
  * [[машинная графика]]
  * [[Геометрическое ядро САПР]]
  * САПР [[EDA]]: проектирование электроники
* [[разработка для IoT и встраиваемых систем]]
  * [[Cortex-M]] | [[Cortex-A]] | [[ARM9]]
  * [[PowerPC]] @ [[Mac Mini G4]] | [[Mac OS Tiger]]
  * [[IoT-платформа]]
* [[ЦОС]] цифровая обработка сигналов
  * [[тонкости раскрутки циклов на многоядерных процесорах]]
  * Обработка звука в плагинах [[LADSPA]]
* [[NimOS]] операционная система на Nim
  * [[гостевая ОС]]
  * [[syslinux]] загрузчик для x86 систем
  * [[Buildroot]] базовый встраиваемый Linux
  * [[X11]]
    * [[оконный менеджер]] для специализированных систем
  * [[bare metal x86]]
* [[разработка компиляторов]]
  * [[объектный граф]]
  * [[синтаксический анализ]]
    * [[ragel]]
    * [[flex/bison]]
    * [[nimly]]
    * [[binaryparse]]
    * [[парсер-комбинаторы]]
    * [[PEG]]
    * [[парсер Markdown]]
  * [[архитектура интерпретатора]]
  * [[библиотека LLVM]]
  * [[встраиваемый интерпретатор NimScript]]
  * [[форк компилятора Nim]]
* [[metaL core]]
  * [[метапрограммированиe]]
  * [[объектный граф]]
    * [[базовый класс узла ОГ|Object]]
  * [[базы знаний]]
  * [[разгребание legacy]]
  * [[eLearning]] адаптивные системы обучения
* [[Как стать соавтором]]
  * [[Авторы]]
  * [[Откуда такие сложности с wiki]]
  * [[GFM]] GitHub Flavoured Markdown
* [[NimConf]] конференции по языку
  * [[FOSDEM]]
  * [[habr]]

#### [A curated list of Nimble packages](https://github.com/nim-lang/Nim/wiki/Curated-Packages)

#### Stefan Salewski [Computer Programming with the Nim Programming Language](http://ssalewski.de/nimprogramming.html)
#### xmonader [Nim Days](https://xmonader.github.io/nimdays/) book

### *Dominik Picheta* [Nim in Action](https://book.picheta.me)

https://livebook.manning.com/book/nim-in-action/

![обложка книги](NimInAction.png)
