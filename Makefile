PROJ = main
CPU ?= cortex-m3
# FREQ = 72000000
BOARD ?= stm32vldiscovery
# BOARD = nucleo-f103rb
OBJ = boot.o

.PHONY: all
all: $(PROJ).elf

%.o: %.S
	arm-none-eabi-as -mthumb -mcpu=$(CPU) -g -c $^ -o $@
# 	$(CC) $(CFLAGS) -c $< -o $@ $@
# %.o: %.c
# 	arm-none-eabi-gcc $(INC) -mthumb -mcpu=$(CPU) -g -c $^ -o $@

$(PROJ).elf: $(OBJ)
	arm-none-eabi-ld -Tmap.ld $^ -o $@  
	arm-none-eabi-objdump -D -S $@ > $@.lst
	arm-none-eabi-readelf -a $@ > $@.debug

clean:
	rm -f $(PROJ).elf $(PROJ).lst $(PROJ).debug $(OBJ)
	rm -f *.o *.out .gdb_history *.lst *.debug


gdb:
	gdb-multiarch -q $(PROJ).elf -ex "target remote :1234"

qemu:
	qemu-system-arm -S -M $(BOARD) -cpu $(CPU) -nographic -kernel $(PROJ).elf -gdb tcp::1234
# 	qemu-system-arm -M stm32-p103 -m 256M -kernel $(PROJ).elf -nographic -serial null -serial mon:stdio

