hello.txt:
	echo "hello world!" > hello.txt

#if the variable is set to a profile,this should work for all
CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp

main.i: main.c
	$(CPP) main.c > main.i

clean:
	rm -f main.i hello.txt

.PHONY: clean