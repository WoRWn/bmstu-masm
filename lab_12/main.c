#include <stdio.h>
#include <stdlib.h>
#include <stddef.h>

size_t asm_strlen(const char *str) {
    size_t len = 0;
    char ch;

    __asm__ volatile (
        "1:\n\t"
        "ldrb %w2, [%1], #1\n\t"
        "cbz %w2, 2f\n\t"
        "add %0, %0, #1\n\t"
        "b 1b\n\t"
        "2:\n\t"
        : "+r" (len), "+r" (str), "=&r" (ch)
        :
        : "memory", "cc"
    );

    return len;
}

void neon_add_arrays(const float *a, const float *b, float *c, size_t n) {
    size_t i = 0;
    size_t limit = n & ~3;

    __asm__ volatile (
        ".arch armv8-a+simd\n\t"
        "1:\n\t"
        "cmp %3, %4\n\t"
        "b.ge 2f\n\t"
        "ld1 {v0.4s}, [%1], #16\n\t"
        "ld1 {v1.4s}, [%2], #16\n\t"
        "fadd v2.4s, v0.4s, v1.4s\n\t"
        "st1 {v2.4s}, [%0], #16\n\t"
        "add %3, %3, #4\n\t"
        "b 1b\n\t"
        "2:\n\t"
        : "+r" (c), "+r" (a), "+r" (b), "+r" (i)
        : "r" (limit)
        : "memory"
    );

    for (; i < n; i++)
        c[i] = a[i] + b[i];
}

int main() {
    char input_str[256];
    printf("[Задача 1] Введите строку: ");
    fgets(input_str, sizeof(input_str), stdin);

    size_t len = asm_strlen(input_str);
    printf("[Задача 1] Длина: %zu\n\n", len);

    size_t N;
    printf("[Задача 2] Введите размер массивов (N): ");
    scanf("%zu", &N);

    float *A = malloc(N * sizeof(float));
    float *B = malloc(N * sizeof(float));
    float *C = malloc(N * sizeof(float));

    if (!A || !B || !C) {
        printf("Ошибка выделения памяти\n");
        return 1;
    }

    printf("[Задача 2] Введите элементы первого массива (A):\n");
    for (size_t i = 0; i < N; i++) {
        printf("A[%zu] = ", i);
        scanf("%f", &A[i]);
    }

    printf("[Задача 2] Введите элементы второго массива (B):\n");
    for (size_t i = 0; i < N; i++) {
        printf("B[%zu] = ", i);
        scanf("%f", &B[i]);
    }

    neon_add_arrays(A, B, C, N);

    printf("[Задача 2] Результат сложения массивов через NEON:\n");
    for (size_t i = 0; i < N; i++)
        printf("  C[%zu] = %.1f\n", i, C[i]);

    free(A);
    free(B);
    free(C);

    return 0;
}