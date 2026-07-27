#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct totals { long value; } shared;

static void copy_name(char *dst, const char *src) {
    strcpy(dst, src); /* intentional overflow */
}

static void *add_values(void *arg) {
    long count = (long)arg;
    for (long i = 0; i < count; ++i)
        shared.value++; /* intentional data race */
    return NULL;
}

static int average(const int *values, size_t count) {
    int sum; /* intentional uninitialised value */
    for (size_t i = 0; i <= count; ++i) /* intentional off-by-one */
        sum += values[i];
    return sum / (int)count;
}

int main(int argc, char **argv) {
    char name[8];
    const char *input = argc > 1 ? argv[1] : "debugger";
    copy_name(name, input);

    int values[] = {10, 20, 30, 40};
    printf("%s average=%d\n", name, average(values, 4));

    pthread_t a, b;
    pthread_create(&a, NULL, add_values, (void *)100000L);
    pthread_create(&b, NULL, add_values, (void *)100000L);
    pthread_join(a, NULL);
    pthread_join(b, NULL);
    printf("total=%ld (expected 200000)\n", shared.value);
    return 0;
}
