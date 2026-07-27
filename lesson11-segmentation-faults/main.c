#include <stdio.h>
static void crash(int *p) { *p = 42; }
int main(void) { int *ptr = NULL; puts("about to crash"); crash(ptr); return 0; }
