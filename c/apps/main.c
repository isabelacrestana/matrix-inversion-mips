#include <stdio.h>
#include <stdlib.h>
#include "matrix-functions.h"

int main() {
    int size;

    printf("Enter the size of the matrix (n for n x n): ");
    scanf("%d", &size);

    float* matrix = allocate_matrix(size);
    float* inverse = allocate_matrix(size);

    read_matrix(matrix, size);

    // Generating the identity matrix to begin the inversion process later
    identity_matrix(inverse, size);

    printf("\nOriginal Matrix:\n");
    print_matrix(matrix, size);


    invert_matrix(matrix, inverse, size);
    printf("\nInverse Matrix:\n");
    print_matrix(inverse, size);

    free_matrix(matrix, size);
    free_matrix(inverse, size);
    return 0;
}