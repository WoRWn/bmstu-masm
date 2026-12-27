.386

PUBLIC out_hex_full_proc
EXTRN number:word

DATA SEGMENT USE16 PUBLIC 'DATA'
    msg db 13,10,"[>] Unsigned HEX: $"
    hex db "0123456789ABCDEF"
DATA ends

CODE SEGMENT USE16 PUBLIC 'CODE'
ASSUME CS:CODE

out_hex_full_proc proc
    push DS
    mov ax, DATA
    mov DS, ax

    mov ah, 09h
    mov dx, offset msg
    int 21h

    mov bx, number
    mov cx, 4

loop_hex:
    rol bx, 4
    mov dl, bl
    and dl, 0Fh

    mov si, offset hex
    add si, dx
    mov dl, [si]

    mov ah, 02h
    int 21h

    loop loop_hex

    pop ds
    ret
out_hex_full_proc endp

CODE ENDS
END
