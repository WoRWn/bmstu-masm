#include <iostream>
#include <iomanip>
#include <cmath>

int main() 
{
    double pi_approx1 = 3.14;
    double pi_approx2 = 3.141596;
    
    double fldpi_value;
    __asm__ volatile (
        "fldpi\n\t"
        "fstpl %0\n\t"
        : "=m" (fldpi_value)
        : 
        : "st"
    );
    
    std::cout << std::setprecision(10);
    
    std::cout << "Сравнение sin(π):\n";
    std::cout << "3.14:           " << sin(pi_approx1) << "\n";
    std::cout << "3.141596:       " << sin(pi_approx2) << "\n";
    std::cout << "fldpi:          " << sin(fldpi_value) << "\n\n";
    
    std::cout << "Сравнение sin(π/2):\n";
    std::cout << "3.14/2:         " << sin(pi_approx1 / 2.0) << "\n";
    std::cout << "3.141596/2:     " << sin(pi_approx2 / 2.0) << "\n";
    std::cout << "fldpi/2:        " << sin(fldpi_value / 2.0) << "\n\n";
    
    std::cout << std::setprecision(18);
    std::cout << "Значения π:\n";
    std::cout << "3.14:           " << pi_approx1 << "\n";
    std::cout << "3.141596:       " << pi_approx2 << "\n";
    std::cout << "fldpi:          " << fldpi_value << "\n";

    std::cout << sizeof(long double);
    
    return 0;
}