section .text
global string_copy

string_copy:
%if __BITS__ == 64
    cmp rdi, rsi
    je .exit
    cmp rdi, rsi
    jb .forward
    lea rax, [rsi + rdx]
    cmp rdi, rax
    jae .forward

    std
    lea rdi, [rdi + rdx - 1]
    lea rsi, [rsi + rdx - 1]
    mov rcx, rdx
    rep movsb
    cld
    ret
.forward:
    cld
    mov rcx, rdx
    rep movsb
    ret
.exit:
    ret
%else
    push ebp
    mov ebp, esp
    push ebx
    mov ecx, [ebp + 8]
    mov edx, [ebp + 12]
    mov eax, [ebp + 16]

    cmp ecx, edx
    je .exit
    cmp ecx, edx
    jb .forward
    lea ebx, [edx + eax]
    cmp ecx, ebx
    jae .forward

    std
    lea ecx, [ecx + eax - 1]
    lea edx, [edx + eax - 1]
    mov edi, ecx
    mov esi, edx
    mov ecx, eax
    rep movsb
    cld
    jmp .exit
.forward:
    cld
    mov edi, ecx
    mov esi, edx
    mov ecx, eax
    rep movsb
.exit:
    pop ebx
    pop ebp
    ret
%endif