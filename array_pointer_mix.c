#include <stdio.h>
#include <stdlib.h>

int main()
{
    int arr[] = {10, 20, 30, 40, 50};
    int *p[] = {arr, arr + 1, arr + 2, arr + 3, arr + 4};
    int **ptr = p;

    printf("arr = %-10p \t *arr = %-10d \t &arr = %-10p\n", arr, *arr, &arr);
    printf("p = %-10p \t *p = %-10p \t *p = %-10d\n", p, *p, **p);
    printf("ptr = %-10p \t *ptr = %-10p \t **ptr = %-10d\n", ptr, *ptr, **ptr);

    *ptr++;
    printf("*ptr - p = %ld \t *ptr - arr = %ld \t **ptr = %d\n", ptr - p, *ptr - arr, **ptr);

    ++*ptr;
    printf("*ptr - p = %ld \t *ptr - arr = %ld \t **ptr = %d\n", ptr - p, *ptr - arr, **ptr);

    ++**ptr;
    printf("*ptr - p = %ld \t *ptr - arr = %ld \t **ptr = %d\n", ptr - p, *ptr - arr, **ptr);

    return 0;
}

