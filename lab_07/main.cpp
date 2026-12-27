#include <iostream>

extern "C" 
{
    void string_copy(char* dest, const char* src, size_t len);
}

size_t get_string_length(const char* str) 
{
    size_t len = 0;
#ifdef __x86_64__
    __asm__ __volatile__(
        "mov rdi, %1\n"
        "xor al, al\n"
        "mov rcx, -1\n"
        "repnz scasb\n"
        "not rcx\n"
        "dec rcx\n"
        "mov %0, rcx\n"
        : "=r" (len)
        : "r" (str)
        : "rdi", "rcx", "al", "cc", "memory"
    );
#else
    __asm__ __volatile__(
        "push edi\n"
        "mov edi, %1\n"
        "xor al, al\n"
        "mov ecx, -1\n"
        "repnz scasb\n"
        "not ecx\n"
        "dec ecx\n"
        "mov %0, ecx\n"
        "pop edi\n"
        : "=r" (len)
        : "r" (str)
        : "ecx", "al", "cc", "memory"
    );
#endif
    return len;
}

int main(void) 
{
    const char* source = "Hello world!";
    size_t len = get_string_length(source);

    char* dest = new char[len + 1];
    if (!dest) 
        return 1;

    string_copy(dest, source, len);
    dest[len] = '\0';

    std::cout << "Длина: " << len << std::endl;
    std::cout << "Скопированная строка: " << dest << std::endl;

    delete[] dest;
    return 0;
}