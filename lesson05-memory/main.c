#include <stdint.h>
#include <stdio.h>
int main(void) { uint8_t bytes[8] = {0x10,0x20,0x30,0x40,0x50,0x60,0x70,0x80}; printf("bytes=%p\n", (void *)bytes); return bytes[0] == 0x10 ? 0 : 1; }
