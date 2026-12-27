#include <iostream>
#include <iomanip>
#include <cmath>
#include <chrono>

double func(double x) 
{
    return 2 * sin(x * x - 5);
}

double chord_method_cpp(double a, double b, int iterations) 
{
    double x;
    for (int i = 0; i < iterations; i++) 
    {
        double fa = func(a);
        double fb = func(b);

        if (fa * fb >= 0)
            return NAN;

        x = a - fa * (b - a) / (fb - fa);
        if (fa * func(x) < 0)
            b = x;
        else
            a = x;
    }
    return x;
}

double func_asm(double x)
{
    double result;
    __asm__ volatile (
        "fldl %1\n\t"
        "fmul %%st, %%st\n\t"
        "fldl %2\n\t"
        "fsubp\n\t"
        "fsin\n\t"
        "fadd %%st, %%st\n\t"
        "fstpl %0"
        : "=m" (result)
        : "m" (x), "m" (*(double[]){5.0})
        : "st"
    );
    return result;
}

double chord_method_asm(double a, double b, int iterations) 
{
    double x, fa, fb, fx;
    for (int i = 0; i < iterations; i++) 
    {
        fa = func_asm(a);
        fb = func_asm(b);

        if (fa * fb >= 0)
            return NAN;

        x = a - fa * (b - a) / (fb - fa);
        fx = func_asm(x);
        if (fa * fx < 0)
            b = x;
        else
            a = x;
    }
    return x;
}

int main(void) 
{
    double b = 1.8, a = -1.363234;
    int iterations = 100000;
    
    std::cout << "Функция: 2*sin(x^2 - 5)\n";
    std::cout << "Метод: хорд\n";
    std::cout << "Отрезок: [" << a << ", " << b << "]\n";
    std::cout << "Итераций: " << iterations << "\n\n";
    
    auto start = std::chrono::high_resolution_clock::now();
    double root_cpp = chord_method_cpp(a, b, iterations);
    auto end = std::chrono::high_resolution_clock::now();
    auto time_cpp = std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count();
    
    std::cout << "C++ метод:\n";
    if (!std::isnan(root_cpp))
    {
        std::cout << "  Корень: " << std::setprecision(12) << root_cpp << "\n";
        std::cout << "  f(root): " << func(root_cpp) << "\n";
    }
    else
        std::cout << "  Нет смены знака на промежутке\n";
    std::cout << "  Время: " << time_cpp << " ms\n\n";
    
    start = std::chrono::high_resolution_clock::now();
    double root_asm = chord_method_asm(a, b, iterations);
    end = std::chrono::high_resolution_clock::now();
    auto time_asm = std::chrono::duration_cast<std::chrono::milliseconds>(end - start).count();
    
    std::cout << "ASM метод:\n";
    if (!std::isnan(root_asm))
    {
        std::cout << "  Корень: " << std::setprecision(12) << root_asm << "\n";
        std::cout << "  f(root): " << func(root_asm) << "\n";
    }
    else
        std::cout << "  Нет смены знака на промежутке\n";
    std::cout << "  Время: " << time_asm << " ms\n";
    
    return 0;
}