# `gdb`

* https://apoorvaj.io/hitchhikers-guide-to-the-gdb/

```make
QEMU  = $(QEMU_ARCH) $(QEMU_HW) $(QEMU_CPU)
# запуск в режиме удалённого отладчика: ожидать подключение
QEMU += -s -S

.PHONY: emu
emu: $(FWARE)/hello_c
	# сервер отладки (эмулятор i386 PC)
	$(QEMU) -kernel $< &
	# консольный отладчик
	$(XPATH) $(TDB) -x gdbinit $<
	# графический отладчик
	# $(XPATH) ddd --debugger $(TDB) -x gdbinit $<

```
```
# gdbinit
target remote :1234
hbreak main
c
```
