#include <stdio.h>
#include <stdlib.h>
#include "matrix-functions.h"

// Function to allocate a matrix of specified size
float* allocate_matrix(int size) {
    return (float*)malloc(size * size * sizeof(float));
}

// Function to free a matrix
void free_matrix(float* matrix, int size) {
    free(matrix);
}

// Function to read a matrix from input
void read_matrix(float* matrix, int size) {
    printf("Enter the elements of the matrix (%d x %d):\n", size, size);
    for (int i = 0; i < size * size; i++) {
        printf("Element [%d][%d]: ", i / size, i % size);
        scanf("%f", &matrix[i]);
    }
}

// Function to print a matrix
void print_matrix(float* matrix, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            printf("%8.2f ", matrix[i * size + j]);
        }
        printf("\n");
    }
}

// Function to generate the identity matrix given its size
void identity_matrix(float* identity, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            identity[i * size + j] = (i == j) ? 1.0 : 0.0;
        }
    }
}

// Function to apply gauss jordan method in a matrix
void invert_matrix(float *matrix, float *inverse, int size) {
    float pivot, multiplier;

    for (int i = 0; i < size; i++) {
        pivot = matrix[i * size + i];

        if (pivot == 0) {
            printf("Pivot is zero at line %d: matrix cannot be inverted.\n", i);
            exit(0);
        }

        // Normaliza a linha do pivô
        for (int k = 0; k < size; k++) {
            matrix[i * size + k] /= pivot;
            inverse[i * size + k] /= pivot;
        }

        // Zera os outros elementos da coluna
        for (int j = 0; j < size; j++) {
            if (j == i) continue;

            multiplier = matrix[j * size + i];
            for (int k = 0; k < size; k++) {
                matrix[j * size + k] -= multiplier * matrix[i * size + k];
                inverse[j * size + k] -= multiplier * inverse[i * size + k];
            }
        }
    }
}
