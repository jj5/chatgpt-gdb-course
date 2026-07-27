#include <stdio.h>
#include <string.h>
static int check(const char *s) { return strcmp(s, "swordfish") == 0; }
int main(int argc, char **argv) { if (argc != 2) return 2; puts(check(argv[1]) ? "accepted" : "denied"); return check(argv[1]) ? 0 : 1; }
