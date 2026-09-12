hello.txt:
	echo "hello world!" > hello.txt

#if the variable is set to a profile,this should work for all
CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp
CC=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

%.i: %.c
	$(CPP) $< > $@

%.s: %.i
	$(CC) -S $@

%.o: %.s
	$(AS) $< -o $@

clean:
	rm -f main.i hello.txt

.PHONY: clean