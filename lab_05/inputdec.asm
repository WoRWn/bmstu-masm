.386

PUBLIC inp_dec_proc
EXTRN number:word

DATA SEGMENT USE16 PUBLIC 'DATA'
    buffer db 7, ?, 7 dup(?)
    msg db 13,10,"[>] Enter unsigned dec: $"
DATA ENDS

CODE SEGMENT USE16 PUBLIC 'CODE'
ASSUME CS:CODE, DS:DATA

inp_dec_proc proc
    push DS
    mov ax, DATA
    mov DS, ax

    mov ah, 09h
    mov dx, offset msg
    int 21h

    mov ah, 0Ah
    mov dx, offset buffer
    int 21h

    xor ax, ax
    mov cl, byte ptr [buffer+1]
    test cl, cl
    jz done
    mov si, offset buffer + 2

parse_loop:
    mov dl, [si]
    sub dl, '0'
    cmp dl, 9
    ja skip_bad

    mov dh, 0
    mov di, dx
    mov bx, 10
    mul bx
    add ax, di

skip_bad:
    inc si
    dec cl
    jnz parse_loop

done:
    mov number, ax
    pop DS
    ret
inp_dec_proc endp

CODE ENDS
END
