#include <stdio.h>
static int level3(int x) { return x + 1; }
static int level2(int x) { return level3(x * 2); }
static int level1(int x) { return level2(x + 3); }
int main(void) { printf("%d\n", level1(4)); return 0; }
