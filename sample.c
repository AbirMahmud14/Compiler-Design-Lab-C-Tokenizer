#include <stdio.h>
#include <stdlib.h>

/* This is a multi-line comment
   demonstrating comment extraction */

int global_var = 100; // Global variable declaration

// Function declaration
int calculate(int a, int b);

const float pi = 3.1416;

int main(int argc, char* argv) {
    int x;
    const int y = 10;
    return 0;
}

// Function definition
int calculate(int a, int b) {
    int temp = a + b;
    temp *= 2; // Compound assignment
    return temp;
}
