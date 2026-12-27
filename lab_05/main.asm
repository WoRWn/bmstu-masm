EXTRN inp_dec_proc:NEAR
EXTRN out_hex_full_proc:NEAR
EXTRN out_sign_bin_proc:NEAR
EXTRN find_pow2_proc:NEAR

DATA SEGMENT USE16 PUBLIC 'DATA'
    choice db ?
    number dw 0
    menu db 13,10
         db "1. Input dec (10 ss)",13,10
         db "2. Unsigned hex (16 ss)",13,10
         db "3. Trunc signed bin (2 ss)",13,10
         db "4. Min power of 2 > num",13,10
         db "0. Exit",13,10
         db "Select action: $"
DATA ENDS

STACK SEGMENT USE16 STACK 'STACK'
    db 256 dup(0)
STACK ENDS

CODE SEGMENT USE16 PUBLIC 'CODE'
ASSUME CS:CODE, DS:DATA, SS:STACK

PUBLIC number

menu_table dw inp_dec_proc
           dw out_hex_full_proc
           dw out_sign_bin_proc
           dw find_pow2_proc

start:
    mov ax, DATA
    mov DS, ax

main_loop:
    mov ah, 09h
    mov dx, offset menu
    int 21h

    mov ah, 01h
    int 21h
    sub al, '0'
    mov choice, al

    cmp al, 0
    je exit
    cmp al, 4
    ja main_loop

    mov bl, al
    dec bl
    xor bh, bh
    shl bx, 1

    call menu_table[bx]

    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    int 21h

    jmp main_loop

exit:
    mov ax, 4C00h
    int 21h

CODE ENDS
END start
