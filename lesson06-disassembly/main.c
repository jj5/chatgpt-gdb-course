#include <stdio.h>
static int add_then_double(int a, int b) { return (a + b) * 2; }
int main(void) { printf("%d\n", add_then_double(10, 7)); return 0; }
