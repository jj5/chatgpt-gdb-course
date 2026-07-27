#include <stdio.h>
int global_count = 7;
static int compute(int input) { int doubled = input * 2; int total = doubled + global_count; return total; }
int main(int argc, char **argv) { (void)argv; printf("%d\n", compute(argc)); return 0; }
