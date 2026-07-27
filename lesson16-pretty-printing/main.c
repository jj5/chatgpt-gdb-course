#include <stdio.h>
struct person { const char *name; int age; };
int main(void) { struct person people[] = {{"Ada",36},{"Grace",85}}; printf("%s\n", people[0].name); return 0; }
