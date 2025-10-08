#ifndef MATRIX_FUNCTIONS_H
#define MATRIX_FUNCTIONS_H


// Function to allocate a matrix of size rows x cols
float* allocate_matrix(int size);

// Function to free a matrix
void free_matrix(float* matrix, int size);

// Function to read a matrix from input
void read_matrix(float* matrix, int size);

// Function to print a matrix
void print_matrix(float* matrix, int size);

// Function to generate the identity matrix given its size
void identity_matrix(float* identity, int size);

// Function to apply gauss jordan method in a matrix
void invert_matrix(float *matrix, float *inverse, int size);

#endif // MATRIX_FUNCTIONS_H