#include <stdio.h>
static int square(int x) { return x * x; }
int main(void) { int n = 4; int y = square(n); printf("%d squared is %d\n", n, y); return 0; }
