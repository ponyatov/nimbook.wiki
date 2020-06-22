# Nim LLVM backend

https://github.com/arnetheduck/nlvm

Nim LLVM -- отдельный форк транслятора Nim, предоставляющий более низкоуровневую версию, генерирующую код в формате [[LLVM IR]]. Поскольку оригинальный Nim не поддерживает генерацию в [[WebAssembly]], LLVM-форк предоставляет более короткий способ компиляции в WASM без использования [[Emscripten]].

```sh
~$ git clone -o gh https://github.com/arnetheduck/nlvm.git
~$ cd nlvm
~/nlvm$ git submodule update --init
~/nlvm$ make
```

https://github.com/arnetheduck/nlvm/issues/24
