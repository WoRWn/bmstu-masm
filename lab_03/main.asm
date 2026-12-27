DATA1 SEGMENT
    msg     db 'Enter 10 characters: $'
    str1    db 10 dup(?)   
DATA1 ENDS

DATA2 SEGMENT
    str2    db '     $' 
DATA2 ENDS

STACK SEGMENT STACK
    db 100h dup(?)     
STACK ENDS

CODE SEGMENT
ASSUME CS:CODE, DS:DATA1, ES:DATA2

START:

    mov ax, DATA1
    mov ds, ax

    mov ah, 09h
    mov dx, OFFSET msg
    int 21h

    mov cx, 10
    mov di, OFFSET str1

INPUT_LOOP:
    mov ah, 01h
    int 21h
    mov [di], al
    inc di
    loop INPUT_LOOP

    mov ax, DATA2
    mov es, ax

    mov si, OFFSET str1
    mov di, OFFSET str2

    inc si

    mov cx, 5      

COPY_LOOP:
    mov al, [si]
    mov es:[di], al
    inc di
    add si, 2
    loop COPY_LOOP

    mov ah,02h
    mov dl,0Dh
    int 21h
    mov dl,0Ah
    int 21h

    mov ax, DATA2
    mov ds, ax
    mov dx, OFFSET str2
    mov ah, 09h
    int 21h

    mov ah,4Ch
    int 21h

CODE ENDS
END START