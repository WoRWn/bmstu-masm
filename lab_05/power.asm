.386

PUBLIC find_pow2_proc
EXTRN number:word

DATA SEGMENT USE16 PUBLIC 'DATA'
    msg db 13,10,"[>] Min pow2 > num: $"
    msg_big db "65536$" 
DATA ENDS

CODE SEGMENT USE16 PUBLIC 'CODE'
ASSUME CS:CODE

find_pow2_proc proc
    push DS
    mov ax, DATA
    mov DS, ax

    mov ah, 09h
    mov dx, offset msg
    int 21h

    mov ax, number

    cmp ax, 32768
    jae handle_big_number  

    mov cx, 1

    cmp ax, 0
    je print_pow

next_pow:
    cmp cx, ax
    ja print_pow
    shl cx, 1
    jmp next_pow

handle_big_number:
    mov dx, offset msg_big
    mov ah, 09h
    int 21h
    pop ds
    ret

print_pow:
    mov ax, cx
    mov bx, 10
    xor cx, cx

conv:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne conv

print:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print

    pop ds
    ret
find_pow2_proc endp

CODE ENDS
END
