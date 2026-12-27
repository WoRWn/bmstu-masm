.386
PUBLIC out_sign_bin_proc
EXTRN number:word

DATA SEGMENT USE16 PUBLIC 'DATA'
    msg db 13,10,"[>] Signed BIN (8-bit): $"
DATA ENDS

CODE SEGMENT USE16 PUBLIC 'CODE'
ASSUME CS:CODE, DS:DATA

out_sign_bin_proc PROC
    mov ax, DATA
    mov DS, ax

    mov ah, 09h
    mov dx, offset msg
    int 21h

    mov ax, number
    mov bl, al

    test bl, 80h
    jz  is_positive

    mov dl, '-'
    mov ah, 02h
    int 21h
    neg bl

is_positive:
    mov cx, 8

print_loop:
    shl bl, 1
    jc  bit_is_1
    mov dl, '0'
    jmp print_char
bit_is_1:
    mov dl, '1'

print_char:
    mov ah, 02h
    int 21h
    loop print_loop

    ret
out_sign_bin_proc ENDP

CODE ENDS
END
