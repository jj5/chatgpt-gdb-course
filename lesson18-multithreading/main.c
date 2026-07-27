#include <pthread.h>
#include <stdio.h>
static void *worker(void *arg) { long id = (long)arg; for (int i = 0; i < 3; ++i) printf("worker %ld: %d\n", id, i); return NULL; }
int main(void) { pthread_t a, b; pthread_create(&a, NULL, worker, (void *)1L); pthread_create(&b, NULL, worker, (void *)2L); pthread_join(a, NULL); pthread_join(b, NULL); return 0; }
