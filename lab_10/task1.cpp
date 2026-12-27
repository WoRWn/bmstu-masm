#include <iostream>
#include <chrono>
#include <cmath>

const int ITERATIONS = 10000000;

void test_cpp_float() 
{
    volatile float a = 1.1f, b = 2.2f;
    volatile float res_add = 0.0f;
    volatile float res_mul = 1.0f;

    auto start = std::chrono::high_resolution_clock::now();
    for (int i = 0; i < ITERATIONS; i++) 
    {
        res_add += a + b;
        res_mul *= a * b;
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Float (C++): " 
              << std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count() 
              << " ms" << std::endl;
}

void test_cpp_double() 
{
    volatile double a = 1.1, b = 2.2;
    volatile double res_add = 0.0;
    volatile double res_mul = 1.0;

    auto start = std::chrono::high_resolution_clock::now();
    for (int i = 0; i < ITERATIONS; i++) 
    {
        res_add += a + b;
        res_mul *= a * b;
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Double (C++): " 
              << std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count() 
              << " ms" << std::endl;
}

void test_asm_float() 
{
    volatile float a = 1.1f, b = 2.2f;
    volatile float res_add = 0.0f;
    volatile float res_mul = 1.0f;

    auto start = std::chrono::high_resolution_clock::now();
    for (int i = 0; i < ITERATIONS; i++) 
    {
        __asm__ volatile (
            "flds %2\n\t"
            "fadds %3\n\t"
            "fadds %0\n\t"
            "fstps %0\n\t"
            
            "flds %2\n\t"
            "fmuls %3\n\t"
            "fmuls %1\n\t"
            "fstps %1\n\t"
            : "+m" (res_add), "+m" (res_mul)
            : "m" (a), "m" (b)
            : "memory"
        );
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Float (ASM): " 
              << std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count() 
              << " ms" << std::endl;
}

void test_asm_double() 
{
    volatile double a = 1.1, b = 2.2;
    volatile double res_add = 0.0;
    volatile double res_mul = 1.0;

    auto start = std::chrono::high_resolution_clock::now();
    for (int i = 0; i < ITERATIONS; i++) 
    {
        __asm__ volatile (
            "fldl %2\n\t"
            "faddl %3\n\t"
            "faddl %0\n\t"
            "fstpl %0\n\t"
            
            "fldl %2\n\t"
            "fmull %3\n\t"
            "fmull %1\n\t"
            "fstpl %1\n\t"
            : "+m" (res_add), "+m" (res_mul)
            : "m" (a), "m" (b)
            : "memory"
        );
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Double (ASM): " 
              << std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count() 
              << " ms" << std::endl;
}

int main() 
{
    std::cout << "Итераций: " << ITERATIONS << "\n\n";
    
    test_cpp_float();
    test_cpp_double();
    test_asm_float();
    test_asm_double();
    
    return 0;
}