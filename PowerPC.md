# PowerPC

* IBM [The PowerPC
Compiler Writer’s Guide](https://github.com/ponyatov/nimbook/releases/download/140620-321f/powerpc-cwg.pdf)
Steve Hoxey,
Faraydon Karim,
Bill Hay,
Hank Warren

https://forums.macrumors.com/threads/emulating-a-power-mac-g4-in-qemu.2078233/

```
qemu-system-ppc -M mac99 -m 1G -cpu 7400 -g 1024x768x32 -hda /path/to/hard-drive.img -cdrom /path/to/installer.iso -boot d
```
