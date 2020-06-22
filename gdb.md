# `gdb`

* https://apoorvaj.io/hitchhikers-guide-to-the-gdb/

```make
QEMU  = $(QEMU_ARCH) $(QEMU_HW) $(QEMU_CPU)
QEMU += -s -S

.PHONY: emu
emu: $(FWARE)/hello_c
	$(QEMU) -kernel $< &
	$(XPATH) $(TDB) -x gdbinit $<
	# $(XPATH) ddd --debugger $(TDB) -x gdbinit $<

```
```
# gdbinit
target remote :1234
hbreak main
c
```
