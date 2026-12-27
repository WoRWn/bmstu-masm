#include <iostream>
#include <vector>
#include <iomanip>

void matmul_sse_asm(const float* mtx1, const float* mtx2, float* res_mtx, int size1, int size2, int size3) 
{
    __asm__ volatile (
        "movl %3, %%r8d \n\t" // size1
        "movl %4, %%r9d \n\t" // size2
        "movl %5, %%r10d \n\t" // size3
        "xorl %%r11d, %%r11d \n\t" // i = 0

    ".L_i_loop:\n\t"
        "cmpl %%r8d, %%r11d \n\t"
        "jge .L_done \n\t" // i >= size1

        "movl %%r11d, %%ecx \n\t"
        "imull %%r10d, %%ecx \n\t" // i * size3
        "leaq (%2, %%rcx, 4), %%r14 \n\t" // res_mtx + (i * size3) * 4 байта

        "movl %%r11d, %%ecx \n\t"
        "imull %%r9d, %%ecx \n\t" // i * size2
        "leaq (%1, %%rcx, 4), %%r15 \n\t" // mtx1 + (i * size2) * 4 байта

        "xorl %%edx, %%edx \n\t" // k = 0
    ".L_k_loop:\n\t"
        "cmpl %%r9d, %%edx \n\t"  
        "jge .L_next_i \n\t" // k >= size2

        "movss (%%r15, %%rdx, 4), %%xmm0 \n\t" // mtx1[i][k]
        "shufps $0, %%xmm0, %%xmm0 \n\t" // копия на 4 ячейки 

        "movl %%edx, %%ecx \n\t"
        "imull %%r10d, %%ecx \n\t" // k * size3
        "leaq (%0, %%rcx, 4), %%r12 \n\t" // mtx2 + (k * size3) * 4 байта

        "xorl %%r13d, %%r13d \n\t" // j = 0
    ".L_j_loop:\n\t"
        "cmpl %%r10d, %%r13d \n\t"  
        "jge .L_next_k \n\t" // j >= size3

        "movl %%r10d, %%eax \n\t" 
        "subl %%r13d, %%eax \n\t"
        "cmpl $4, %%eax \n\t"
        "jl .L_j_scalar \n\t" // остаток < 4

        "movups (%%r12, %%r13, 4), %%xmm1 \n\t" // mtx2[k][j...j + 3]
        "mulps %%xmm0, %%xmm1 \n\t" // 4 * 4
        "movups (%%r14, %%r13, 4), %%xmm2 \n\t"
        "addps %%xmm1, %%xmm2 \n\t" // сложение
        "movups %%xmm2, (%%r14, %%r13, 4) \n\t"
        "addl $4, %%r13d \n\t"
        "jmp .L_j_loop \n\t"

    ".L_j_scalar:\n\t"
        "cmpl %%r10d, %%r13d \n\t"
        "jge .L_next_k \n\t"
        "movss (%%r12, %%r13, 4), %%xmm1 \n\t" 
        "mulss %%xmm0, %%xmm1 \n\t"
        "movss (%%r14, %%r13, 4), %%xmm2 \n\t"
        "addss %%xmm1, %%xmm2 \n\t"
        "movss %%xmm2, (%%r14, %%r13, 4) \n\t"
        "incl %%r13d \n\t"
        "jmp .L_j_loop \n\t"

    ".L_next_k:\n\t"
        "incl %%edx \n\t"
        "jmp .L_k_loop \n\t"

    ".L_next_i:\n\t"
        "incl %%r11d \n\t"
        "jmp .L_i_loop \n\t"

    ".L_done:\n\t"
        :
        : "r"(mtx2), "r"(mtx1), "r"(res_mtx), 
          "m"(size1), "m"(size2), "m"(size3) 
        : "memory", "cc",
          "rax", "rcx", "rdx",                
          "r8", "r9", "r10",                  
          "r11", "r12", "r13", "r14", "r15",    
          "xmm0", "xmm1", "xmm2"           
    );
}

int main() 
{
    int size1, size2, size3;
    std::cout << "Введите размеры size1, size2, size3 матриц (size1 x size2) и (size2 x size3): ";
    if (!(std::cin >> size1 >> size2 >> size3)) 
        return 1;

    std::vector<float> mtx1(size1 * size2);
    std::vector<float> mtx2(size2 * size3);
    std::vector<float> res_mtx(size1 * size3, 0.0f);

    std::cout << "Введите матрицу mtx1 (" << size1 << " x " << size2 << "):\n";
    for (auto& val : mtx1) 
        std::cin >> val;

    std::cout << "Введите матрицу mtx2 (" << size2 << " x " << size3 << "):\n";
    for (auto& val : mtx2) 
        std::cin >> val;

    matmul_sse_asm(mtx1.data(), mtx2.data(), res_mtx.data(), size1, size2, size3);

    std::cout << "\nРезультат res_mtx (" << size1 << " x " << size3 << "):\n";
    for (int i = 0; i < size1; ++i) 
    {
        for (int j = 0; j < size3; ++j) 
            std::cout << std::setw(8) << std::fixed << std::setprecision(2) << res_mtx[i * size3 + j] << " ";
        std::cout << "\n";
    }
    return 0;
}