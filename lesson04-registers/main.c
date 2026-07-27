#include <stdint.h>
#include <stdio.h>
static uint64_t mix(uint64_t a, uint64_t b) { return (a << 3) ^ (b + 7); }
int main(void) { printf("result=%llu\n", (unsigned long long)mix(5, 9)); return 0; }
